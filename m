From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtc: init at 0.2.12
Date: Fri, 05 Feb 2021 23:24:19 +0000
Message-ID: <112070.rc571304226@nixpkgs.nixlore.dev>
In-Reply-To: <112070.patch.913130b33954@nixpkgs.nixlore.dev>
References: <112070@nixpkgs.nixlore.dev> <112070.patch.913130b33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112070#discussion_r571304226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,23 @@
> +{ callPackages, fetchFromGitHub, lib, rustPlatform, stdenv }:

```suggestion
{ fetchFromGitHub, lib, rustPlatform }:
```

Should have noticed that earlier...
