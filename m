From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 10:09:44 +0000
Message-ID: <214840.rc1097178589@nixpkgs.nixlore.dev>
In-Reply-To: <214840.rc1097175673@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev> <214840.rc1097175673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#discussion_r1097178589
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10041,7 +10041,7 @@ with pkgs;
>    grocy = callPackage ../servers/grocy { };
>  
>    inherit (callPackage ../servers/nextcloud {})
> -    nextcloud23 nextcloud24 nextcloud25;
> +    nextcloud nextcloud23 nextcloud24 nextcloud25;

that name comes out of a brief discussion in #212912, I am not opposed to `mkNextcloudPackage`, but would it not be spelled `mkNextcloudDerivation`? is there a canonical way to do this that can be found elsewhere? I am keen to make this feel like the rest of the repo
