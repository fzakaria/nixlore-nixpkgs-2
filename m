From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 12:06:48 +0000
Message-ID: <142789.rc735533133@nixpkgs.nixlore.dev>
In-Reply-To: <142789@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#discussion_r735533133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # Needs patch to work with Mercurial 4.8
> +  # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg
> +  patches =
> +    fetchpatch {
> +      url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";
> +      sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
> +    };

```suggestion
      (fetchpatch {
        url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";
        sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
      };
    )]
```
