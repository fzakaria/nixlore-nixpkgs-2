From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Thu, 31 Aug 2023 17:47:06 +0000
Message-ID: <240990.rc1311988717@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1311988717
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "sddm-catppuccin-theme";
> +  version = "unstable-2022-12-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "catppuccin";
> +    repo = "sddm";
> +    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
> +    sha256 = "ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";

```suggestion
    rev = "7fc67d1027cdb7f4d833c5d23a8c34a0029b0661";
    hash = "sha256-SjYwyUvvx/ageqVH5MmYmHNRKNvvnF3DYMJ/f2/L+Go=";
```
Bumped to latest
