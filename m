From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:19:12 +0000
Message-ID: <210685.rc1089815876@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089815876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,23 @@
> +# Julia {#sec-julia}
> +
> +### Installing Julia Packages {#sssec-installing-julia-packages}
> +
> +Most Julia compilers available in Nixpkgs have a passthru attribute
> +called `withPackages`. This function permits creating a collection of
> +packages ready for use in Julia as in many other language frameworks.
> +For example, to make the package `Plots` available to Julia you can run

```suggestion
For example, to make the package `Plots` available to Julia you can use the following attr
```
