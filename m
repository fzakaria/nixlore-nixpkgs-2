From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] synology-drive-client: init at 3.0.2
Date: Thu, 11 Nov 2021 13:40:38 +0000
Message-ID: <144706.rc747507669@nixpkgs.nixlore.dev>
In-Reply-To: <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev> <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706#discussion_r747507669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27924,6 +27924,8 @@ with pkgs;
>  
>    dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
>  
> +  synology-drive-client = callPackage ../applications/networking/synology/drive.nix { };

```suggestion
  synology-drive-client = callPackage ../applications/networking/synology-drive-client { };
```
