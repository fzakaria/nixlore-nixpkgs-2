From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Sun, 22 Oct 2023 14:50:25 +0000
Message-ID: <240531.rc1367918997@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246731792@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246731792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1367918997
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +The module system provides its caller with _all_ the options and their values. It is up to the [application] to assign meaning to the options and to pick options (typically one option) that represents the value of the entire configuration.
> +
> +### Module {#module-system-concept-module}
> +
> +
> +
> +A module is a function that produces part of the configuration.

>  don't think reference documentation is a good place to dispel all "wrong" intuitions.

Btw this is not reference documentation right? See also my comment about moving this to nix.dev under "Concepts"
