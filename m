From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 12:23:05 +0000
Message-ID: <194518.rc987859156@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r987859156
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librist/default.nix b/pkgs/os-specific/linux/librist/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "nanake";
> +    repo = "librist";
> +    rev = "v${version}";
> +    sha256 = "sha256-EgWEMRiBJGq7ILmRqdL7Ok6/FhZNmYgiYyWHUhTZqCA=";
> +  };

```suggestion
  src = fetchFromGitLab {
    domain = "code.videolan.org";
    owner = "rist";
    repo = "librist";
    rev = "v${version}";
    hash = "sha256-EgWEMRiBJGq7ILmRqdL7Ok6/FhZNmYgiYyWHUhTZqCA=";
  };
```
