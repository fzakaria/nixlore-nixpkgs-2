From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 29 Jun 2023 14:45:19 +0000
Message-ID: <240531.rc1246725094@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1246725094
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +
> +
> +A configuration is the result of [module evaluation](#module-system-concept-evaluation).
> +
> +It consists of a set of options. Each option is identified by an [attribute path], and may produce a single value (which may in turn be a composite value such as an attribute set).
> +
> +The module system provides its caller with _all_ the options and their values. It is up to the [application] to assign meaning to the options and to pick options (typically one option) that represents the value of the entire configuration.

This hard to unpack. This needs more detail or maybe examples, or maybe we can leave that out entirely at this point.
