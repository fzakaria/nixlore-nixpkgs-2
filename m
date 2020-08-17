From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:11:37 +0000
Message-ID: <95700.rc471748695@nixpkgs.nixlore.dev>
In-Reply-To: <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471748695
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +*NOTE:* Tests should only be disabled if they don't agree with nix,
> +failing tests can still be a good indication that the package is not
> +in a valid state.
> +
> +#### Using pytest
> +
> +Pytest is the most common test runner for python repositories. A trivial
> +test run would be:

Good, but I worry that people will stop reading here and miss the section on ``pytestCheckHook``, which I prefer. So maybe a forward reference to that section here?
