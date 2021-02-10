From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: init at 2020-01-07
Date: Wed, 10 Feb 2021 09:40:33 +0000
Message-ID: <112631.rc573580092@nixpkgs.nixlore.dev>
In-Reply-To: <112631.patch.599132aff2ae@nixpkgs.nixlore.dev>
References: <112631@nixpkgs.nixlore.dev> <112631.patch.599132aff2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112631#discussion_r573580092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "20200107";
> +  src = fetchFromGitHub {
> +    owner = "burrowers";
> +    repo = pname;
> +    rev = "835f4aadf321521acf06aac4d5068473dc4b2ac1";
> +    sha256 = "sha256-NodsVHRll2YZoxrhmniJvelQOStG82u3kJyc0t8OXD8=";
> +  };
> +  vendorSha256 = "sha256-x2fk2QmZDK2yjyfYdK7x+sQjvt7tuggmm8ieVjsNKek=";

```suggestion
  };

  vendorSha256 = "sha256-x2fk2QmZDK2yjyfYdK7x+sQjvt7tuggmm8ieVjsNKek=";
```
