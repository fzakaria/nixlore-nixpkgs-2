From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 14:35:13 +0000
Message-ID: <124866.rc641945902@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641935788@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641935788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641945902
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> +{ nixpkgs, systems }:

(my fact are not as up to date as @Mic92) I think the pattern they use https://github.com/numtide/flake-utils/blob/master/simpleFlake.nix#L44 will be flawed in nixpkgs, because `import <nixpkgs>` kills some pipelines (I've been guilty of that :) ), as well as just being side-effecty patterns. I'd prefer to pass it as argument, but I'd be happy to hear other arguments on this.
