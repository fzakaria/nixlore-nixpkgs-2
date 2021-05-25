From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 22:58:57 +0000
Message-ID: <124435.rc639263256@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639263256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/conduit/default.nix b/pkgs/servers/conduit/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchFromGitLab, rustPlatform, }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "conduit";
> +  version = "git";

```suggestion
  version = "unstable-2021-MM-DD";
```

We usually reference the date in this format for unstable versions.
