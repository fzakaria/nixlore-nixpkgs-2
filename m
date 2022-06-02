From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 21.12.0 -> 22.05.0, added myself as maintainer
Date: Thu, 02 Jun 2022 09:54:25 +0000
Message-ID: <162208.rc887778530@nixpkgs.nixlore.dev>
In-Reply-To: <162208.patch.1a729fc83084@nixpkgs.nixlore.dev>
References: <162208@nixpkgs.nixlore.dev> <162208.patch.1a729fc83084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162208#discussion_r887778530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4635,7 +4635,7 @@ with pkgs;
>  
>    circus = callPackage ../tools/networking/circus { };
>  
> -  citrix_workspace = citrix_workspace_21_12_0;
> +  citrix_workspace = citrix_workspace_22_05_0;
>  
>    inherit (callPackage ../applications/networking/remote/citrix-workspace { })
>      citrix_workspace_20_04_0

lets be honest: do we really need **every** version here?
