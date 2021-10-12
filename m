From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 17:41:24 +0000
Message-ID: <140076.rc727359564@nixpkgs.nixlore.dev>
In-Reply-To: <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727359564
X-GitHub-Login: SuperSandro2000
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

```suggestion
  teamviewer = libsForQt5.callPackage ../applications/networking/remote/teamviewer { };
```
