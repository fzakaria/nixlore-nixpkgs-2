From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishplugins: forgit fix dependency linking
Date: Wed, 28 Apr 2021 14:42:08 +0000
Message-ID: <120962.rc622249660@nixpkgs.nixlore.dev>
In-Reply-To: <120962.patch.0b17e1ac7be1@nixpkgs.nixlore.dev>
References: <120962@nixpkgs.nixlore.dev> <120962.patch.0b17e1ac7be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120962#discussion_r622249660
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -15,7 +15,7 @@ lib.makeScope newScope (self: with self; {
>  
>    foreign-env = callPackage ./foreign-env { };
>  
> -  forgit-fish = callPackage ./forgit.nix { };
> +  forgit = callPackage ./forgit.nix { };

Nitpicks:
* it would be better to put the attribute rename in a separate commit,
* commit format should also be of the form: "fishPlugins.forgit: ...".
