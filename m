From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 18:11:38 +0000
Message-ID: <140076.rc727380348@nixpkgs.nixlore.dev>
In-Reply-To: <140076.rc727359564@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.rc727359564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727380348
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9583,7 +9583,7 @@ with pkgs;
>  
>    ted = callPackage ../tools/typesetting/ted { };
>  
> -  teamviewer = libsForQt514.callPackage ../applications/networking/remote/teamviewer { };
> +  teamviewer = libsForQt515.callPackage ../applications/networking/remote/teamviewer { };

Done in 6926cbb4a3d19ebaf32d0b082b62a0eeef0007ea.
