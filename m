From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:19:24 +0000
Message-ID: <95700.rc471752635@nixpkgs.nixlore.dev>
In-Reply-To: <95700.rc471747685@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.rc471747685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471752635
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +normal derivation. This is due to many python packages not behaving well
> +to the pre-installed version of the package. Version info, and natively
> +compiled extensions generally only exist in the install directory, and
> +thus can cause issues when a test suite asserts on that behavior.
> +
> +*NOTE:* Tests should only be disabled if they don't agree with nix,
> +failing tests can still be a good indication that the package is not
> +in a valid state.

I forgot about this. Thanks for reminding me
