From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Sun, 16 Jan 2022 22:46:38 +0000
Message-ID: <152936.rc785528311@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.41466d50c6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r785528311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,91 +1,30 @@
> [...]
> -
> -  src = fetchFromGitHub {
> -    owner = "citra-emu";
> -    repo = "citra";
> -    rev = "5a7d80172dd115ad9bc6e8e85cee6ed9511c48d0";
> -    sha256 = "sha256-vy2JMizBsnRK9NBEZ1dxT7fP/HFhOZSsC+5P+Dzi27s=";
> -    fetchSubmodules = true;
> +{ branch ? "nightly", libsForQt5, fetchFromGitHub }:

```suggestion
{ branch, libsForQt5, fetchFromGitHub }:
```
This is always provided.
