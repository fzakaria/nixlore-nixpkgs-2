From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:55:17 +0000
Message-ID: <223664.rc1157526091@nixpkgs.nixlore.dev>
In-Reply-To: <223664.r1371357307@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.r1371357307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157526091
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
> @@ -0,0 +1,39 @@
> [...]
> +)
> +
> +print(
> +    "The python interpreter has correctly loaded the old version of"
> +    f" libstdc++ as expected: {loaded_libraries}",
> +    file=sys.stderr,
> +)
> +sys.exit(1)

it feels a bit odd to print "currectly loaded ... as expected" and then fail with exit code 1... isn't this a test failure?
