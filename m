From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: add languagePacks config
Date: Sun, 18 Dec 2022 12:54:19 +0000
Message-ID: <206698.rc1051595147@nixpkgs.nixlore.dev>
In-Reply-To: <206698.rc1051594679@nixpkgs.nixlore.dev>
References: <206698@nixpkgs.nixlore.dev> <206698.rc1051594679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206698#discussion_r1051595147
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -136,10 +244,19 @@ in
>        };
>  
>      # Preferences are converted into a policy
> -    programs.firefox.policies = mkIf (cfg.preferences != { }) {
> +    programs.firefox.policies = {

The worst result is adding an empty item to the file. I thought it doesn't deserve to make the code more complicated.
