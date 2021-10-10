From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Sun, 10 Oct 2021 09:18:46 +0000
Message-ID: <140131.rc725607429@nixpkgs.nixlore.dev>
In-Reply-To: <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r725607429
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3Packages, mopidy }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "Mopidy-Jellyfin";

```suggestion
  pname = "mopidy-jellyfin";
```

The packages name should follow PEP 503 nowadays, see https://nixos.org/manual/nixpkgs/stable/#contributing in the "Contributing guidelines" section.

This will no longer allow to inherit `pname` for `src`.
