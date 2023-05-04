From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Thu, 04 May 2023 16:37:07 +0000
Message-ID: <229208.rc1185256305@nixpkgs.nixlore.dev>
In-Reply-To: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1185256305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "google-research";
> +    repo = "google-research";
> +    sparseCheckout = [ "rouge/testdata" ];
> +    rev = "1d4d2f1aa6f2883a790d2ae46a6ee8ab150d8f31";
> +    hash = "sha256-ojqk6U2caS7Xz4iGUC9aQVHrKb2QNvMlPuQAL/jJat0=";
> +  };
> +in buildPythonPackage rec {
> +  pname = "rouge_score";

```suggestion
  pname = "rouge-score";
```
