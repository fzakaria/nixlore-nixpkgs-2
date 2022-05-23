From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: match gcc version
Date: Mon, 23 May 2022 13:16:08 +0000
Message-ID: <173755.c1134666512@nixpkgs.nixlore.dev>
In-Reply-To: <173755@nixpkgs.nixlore.dev>
References: <173755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173755#issuecomment-1134666512
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz this blocks unstable-small:
> pkgs/development/compilers/gcc/10/default.nix:1:1 called with unexpected argument 'langD'

Do you have any idea how to fix this? If not, we'll have to revert this ASAP because 22.05 would contain this issue as well. cc @mweinelt
