From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Thu, 07 Jul 2022 15:29:15 +0000
Message-ID: <180500.rc916010318@nixpkgs.nixlore.dev>
In-Reply-To: <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev> <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#discussion_r916010318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  propagatedBuildInputs =
> +    [ pandas numpy scikit-learn scipy lxml bs4 matplotlib sarge ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/joaopalotti/trectools";
> +    description =
> +      "Python library for assisting Information Retrieval (IR) practitioners with TREC-like campaigns";

```suggestion
    description = "Library for assisting Information Retrieval (IR) practitioners with TREC-like campaigns";
```
