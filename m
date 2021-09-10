From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Fri, 10 Sep 2021 07:30:08 +0000
Message-ID: <135543.rc705958876@nixpkgs.nixlore.dev>
In-Reply-To: <135543.patch.86276be22468@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev> <135543.patch.86276be22468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543#discussion_r705958876
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasteners/2.nix b/pkgs/development/python-modules/fasteners/2.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    nosetests
> +  '';
> +
> +  meta = with lib; {
> +    description = "A python package that provides useful locks";

```suggestion
    description = "A python package that provides useful locks";
    longDescription = ''
      Python standard library provides a lock for threads (both a reentrant one, and a non-reentrant one, see below). Fasteners extends this, and provides a lock for processes, as well as Reader Writer locks for both threads and processes.
    '';
```
