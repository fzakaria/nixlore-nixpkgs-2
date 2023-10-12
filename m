From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 12 Oct 2023 14:14:36 +0000
Message-ID: <240531.rc1356896418@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246731792@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246731792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1356896418
X-GitHub-Login: zmitchell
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

> I don't think reference documentation is a good place to dispel all "wrong" intuitions.

I actually agree with this in principle, but I think “intuition” is the wrong word. Users don’t have a “gut feeling” that modules are defined as attribute sets, they have real, actual experience _seeing_ them defined as attribute sets. In that context I think clarification is warranted.
