From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmartcols: init at v2.36.1
Date: Mon, 21 Dec 2020 18:49:30 +0000
Message-ID: <107207.rc546871192@nixpkgs.nixlore.dev>
In-Reply-To: <107207.patch.95c123d18318@nixpkgs.nixlore.dev>
References: <107207@nixpkgs.nixlore.dev> <107207.patch.95c123d18318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107207#discussion_r546871192
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmartcols/default.nix b/pkgs/development/libraries/libsmartcols/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "karelzak";
> +    repo = "util-linux";
> +    rev = version;
> +    sha256 = "0z7nv054pqhlihqiw0vk3h40j0cxk1yxf8zzh0ddmvk6834cnyxs";
> +  };
> +
> +  configureFlags = ["--disable-all-programs" "--enable-libsmartcols"];

```suggestion
  configureFlags = [ "--disable-all-programs" "--enable-libsmartcols" ];
```

This is how it's formatted with nixpkgs-fmt. Personal preference, feel free to ignore.
