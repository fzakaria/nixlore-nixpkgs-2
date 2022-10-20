From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 20 Oct 2022 03:25:14 +0000
Message-ID: <130835.rc1000106822@nixpkgs.nixlore.dev>
In-Reply-To: <130835.patch.0c8ace38c233@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.patch.0c8ace38c233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r1000106822
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-HmL7Xopj0gSokjyQY4Umy+5HKUKdRdBE7glMbrsk00c=";
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "dynamic-grammar-libs"
> +    # "better-build-info"

```suggestion
```
