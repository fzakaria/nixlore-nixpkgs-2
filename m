From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linvstmanager: init at 1.1.1
Date: Tue, 07 Mar 2023 20:39:11 +0000
Message-ID: <219919.rc1128559222@nixpkgs.nixlore.dev>
In-Reply-To: <219919.patch.c051db62ce63@nixpkgs.nixlore.dev>
References: <219919@nixpkgs.nixlore.dev> <219919.patch.c051db62ce63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219919#discussion_r1128559222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30113,6 +30113,8 @@ with pkgs;
>  
>    linssid = libsForQt5.callPackage ../applications/networking/linssid { };
>  
> +  linvstmanager = callPackage ../applications/audio/linvstmanager { };

```suggestion
  linvstmanager = qt5.callPackage ../applications/audio/linvstmanager { };
```
