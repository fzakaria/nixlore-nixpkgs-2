From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recursivePthLoader: fix cross compilation
Date: Tue, 09 Aug 2022 05:38:44 +0000
Message-ID: <185635.c1208937324@nixpkgs.nixlore.dev>
In-Reply-To: <185635@nixpkgs.nixlore.dev>
References: <185635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185635#issuecomment-1208937324
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compileall` is for generating the bytecodes, I'm not sure whether they are platform agnostic.

Edit: they are indeed platform independent, see https://stackoverflow.com/a/23526434
