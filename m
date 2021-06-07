From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/functions/debug: convert to CommonMark
Date: Mon, 07 Jun 2021 01:23:32 +0000
Message-ID: <125957.rc646219663@nixpkgs.nixlore.dev>
In-Reply-To: <125957.patch.fbfdc8fc0b9a@nixpkgs.nixlore.dev>
References: <125957@nixpkgs.nixlore.dev> <125957.patch.fbfdc8fc0b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125957#discussion_r646219663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/debug.section.md b/doc/functions/debug.section.md
> @@ -0,0 +1,5 @@
> +# Debugging Nix Expressions {#sec-debug}
> +
> +Nix is a unityped, dynamic language, this means every value can potentially appear anywhere. Since it is also non-strict, evaluation order and what ultimately is evaluated might surprise you. Therefore it is important to be able to debug nix expressions.
> +
> +In the `lib/debug.nix` file you will find a number of functions that help (pretty-)printing values while evaluation is runnnig. You can even specify how deep these values should be printed recursively, and transform them on the fly. Please consult the docstrings in `lib/debug.nix` for usage information.

runnnig
