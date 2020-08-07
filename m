From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 00:35:54 +0000
Message-ID: <94810.rc466757269@nixpkgs.nixlore.dev>
In-Reply-To: <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev> <94810.patch.416cfc71c0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#discussion_r466757269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pipr/default.nix b/pkgs/applications/misc/pipr/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +, bubblewrap
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pipr";
> +  version = "v0.0.12";

```suggestion
  version = "0.0.12";
```
