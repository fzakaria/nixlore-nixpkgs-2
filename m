From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: init at 1.15.1
Date: Sun, 07 Jan 2024 23:00:43 +0000
Message-ID: <246307.rc1444088806@nixpkgs.nixlore.dev>
In-Reply-To: <246307.patch.62dae1e35264@nixpkgs.nixlore.dev>
References: <246307@nixpkgs.nixlore.dev> <246307.patch.62dae1e35264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246307#discussion_r1444088806
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41793,4 +41793,6 @@ with pkgs;
>    gitrs = callPackage ../tools/misc/gitrs { };
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
> +
> +  icloudpd = callPackage ../applications/networking/icloudpd { };

```suggestion
```
