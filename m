From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/stage1: shellcheck fixes
Date: Sat, 18 Dec 2021 01:35:42 +0000
Message-ID: <151143.c997119719@nixpkgs.nixlore.dev>
In-Reply-To: <151143@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143#issuecomment-997119719
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the stage-1 script is run with ash instead of bash, however in shellcheck [ash is a alias to dash](https://github.com/koalaman/shellcheck/blob/23cddb037e93c2c1d3ae7c6bb4e159b9840e477b/src/ShellCheck/Data.hs#L134) and ash supports more features from bash than dash https://github.com/koalaman/shellcheck/issues/853
