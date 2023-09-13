From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Wed, 13 Sep 2023 08:15:21 +0000
Message-ID: <254741.rc1324147942@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1323677710@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1323677710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1324147942
X-GitHub-Login: asymmetric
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
> +
> +For a more formal definition of the different platform support tiers, see [RFC046]. Note though that the platform list in [Appendix A] is out of date.

it's not clear what hasn't been implemented. I don't want readers to have to figure that out by reading the whole RFC. That's why I mentioned specifically the platform list.
