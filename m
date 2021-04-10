From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.karton-core: init at 4.2.0
Date: Sat, 10 Apr 2021 23:51:56 +0000
Message-ID: <119082.rc611107208@nixpkgs.nixlore.dev>
In-Reply-To: <119082.patch.fac3725e5bc5@nixpkgs.nixlore.dev>
References: <119082@nixpkgs.nixlore.dev> <119082.patch.fac3725e5bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119082#discussion_r611107208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = [ minio redis ];
> +
> +  checkPhase = "python -m unittest discover";
> +
> +  meta = with lib; {
> +    description = "Distributed malware processing framework based on Python, Redis and MinIO";
> +    homepage = "https://github.com/CERT-Polska/karton";

One can get to the documentation from the source repo with one click but from my point of view it's nicer to link directly to the documentation.

```suggestion
    homepage = "https://karton-core.readthedocs.io/";
```
