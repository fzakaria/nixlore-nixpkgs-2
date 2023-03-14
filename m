From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 14 Mar 2023 20:08:06 +0000
Message-ID: <220003.rc1136134823@nixpkgs.nixlore.dev>
In-Reply-To: <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev> <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#discussion_r1136134823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -71,6 +71,20 @@ rec {
> [...]
> +    postPatch = "popd";
> +
> +    patches = [
> +      (fetchpatch {
> +        url = "https://gist.github.com/joanbm/963906fc6772d8955faf1b9cc46c6b04/raw/0f99aa10d47b524aa0e6e3845664deac3a1ad9d9/nvidia-470xx-fix-linux-6.2.patch";
> +        hash = "sha256-5n5/4ivK8od8EJNJf0PI9ZZ4U5RjOw+h4HakA+lmW1c=";
> +      })
> +      (fetchpatch {

```suggestion
      # https://gist.github.com/joanbm/d10e9cbbbb8e245b6e7e27b2db338faf
      (fetchpatch {
```
