From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Fri, 18 Dec 2020 00:48:40 +0000
Message-ID: <107057.rc545500953@nixpkgs.nixlore.dev>
In-Reply-To: <107057.rc545438388@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.rc545438388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545500953
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,46 @@
> +{ fetchFromGitHub
> +, pkgs

I now removed `pkgs` from the arguments completely requiring the direct descendent. Please tell me if that is ok or if I should only have done it for `buildInputs` or maybe not for `stdenv`?
