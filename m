From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.1.4 -> 15.2.2
Date: Sat, 06 Aug 2022 16:16:42 +0000
Message-ID: <183718.rc939546699@nixpkgs.nixlore.dev>
In-Reply-To: <183718.rc939546427@nixpkgs.nixlore.dev>
References: <183718@nixpkgs.nixlore.dev> <183718.rc939546427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183718#discussion_r939546699
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -21,6 +21,7 @@
>  , groups ? null
>  , ignoreCollisions ? false
>  , buildInputs ? []
> +, additionalConfPaths ? []

Sure, any reasoning just out of curiosity?
