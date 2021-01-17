From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumatui: init at 0.1.16
Date: Sun, 17 Jan 2021 23:59:06 +0000
Message-ID: <91644.rc559259606@nixpkgs.nixlore.dev>
In-Reply-To: <91644.patch.fdc6a542d0f2@nixpkgs.nixlore.dev>
References: <91644@nixpkgs.nixlore.dev> <91644.patch.fdc6a542d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91644#discussion_r559259606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rumatui/default.nix b/pkgs/applications/networking/instant-messengers/rumatui/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv
> +, fetchFromGitHub
> +, rustPlatform
> +, pkgconfig

```suggestion
, pkg-config
```
