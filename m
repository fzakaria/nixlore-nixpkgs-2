From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.4.11 -> 2.4.12
Date: Mon, 14 Jun 2021 10:48:07 +0000
Message-ID: <126809.rc650840769@nixpkgs.nixlore.dev>
In-Reply-To: <126809.patch.4489d3e844ef@nixpkgs.nixlore.dev>
References: <126809@nixpkgs.nixlore.dev> <126809.patch.4489d3e844ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126809#discussion_r650840769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -1,22 +1,34 @@
> [...]
> +, ldc
> +, installShellFiles
> +, pkg-config
> +, curl
> +, sqlite
> +, libnotify
> +, withSystemd ? stdenv.isLinux
> +, systemd ? null

```suggestion
, systemd
```
