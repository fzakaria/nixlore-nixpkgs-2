From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Wed, 13 Sep 2023 08:55:24 +0000
Message-ID: <254741.rc1324199048@nixpkgs.nixlore.dev>
In-Reply-To: <254741@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1324199048
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/platform-support.appendix.md b/doc/platform-support.appendix.md
> @@ -0,0 +1,11 @@
> +# Platform Support {#appendix-platform-support}
> +
> +Currently, the `x86_64-linux` platform receives the highest level of support, both in terms of CI and of developer attention.
> +The `aarch64-linux` plaform is also well supported, with most packages building succesfully in CI.
> +
> +On Darwin, `aarch64-darwin` receives better support than `x86_64-darwin`.

Isn't `x86_64-darwin` and `aarch64-darwin` situation more complicated than really comparable levels because from time to time CI before merging actually works better for the former?
