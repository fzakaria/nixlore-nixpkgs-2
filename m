From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: init at 1.15.1
Date: Sun, 07 Jan 2024 23:01:51 +0000
Message-ID: <246307.rc1444088970@nixpkgs.nixlore.dev>
In-Reply-To: <246307.patch.62dae1e35264@nixpkgs.nixlore.dev>
References: <246307@nixpkgs.nixlore.dev> <246307.patch.62dae1e35264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246307#discussion_r1444088970
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/icloudpd/default.nix b/pkgs/applications/networking/icloudpd/default.nix
> @@ -0,0 +1,69 @@
> +{ lib

If you move this file to `pkgs/by-name/ic/icloudpd/package.nix`, you won't need to add it to `all-packages.nix`
