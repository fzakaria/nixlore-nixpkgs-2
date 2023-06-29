From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 29 Jun 2023 14:56:17 +0000
Message-ID: <240531.rc1246739802@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1246739802
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +:::
> +
>  ## Introduction {#module-system-introduction}
>  
>  The module system is a language for handling configuration, implemented as a Nix library.
>  
> -Compared to plain Nix, it adds documentation, type checking and composition or extensibility.
> +It was historically known as the NixOS module system.

We should clarify the target audience here. It's legitimate to introduce it as an eDSL or library thing unrelated to NixOS, but currently it's very abstract (which is also legitimate). Maybe examples for illustation will help leverage intuition. Most developers don't have the PLT background to make use of all the terms here, and no Nix background to make use of the code tokens. Linking to them in the overview may not be all that helpful, as their documentation does not answer any of the questions raised here.
