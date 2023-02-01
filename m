From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Wed, 01 Feb 2023 05:01:06 +0000
Message-ID: <200788.c1411464914@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1411464914
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is mostly ok now. But I found that there are a few extraneous binaries in the final output:
`next-dev`  `node-file-trace`  `swc-ast-explorer` `turbopack-create-test-app`  `xtask`
Are they all part of the turbo cli? Maybe xtask does not belong here.
