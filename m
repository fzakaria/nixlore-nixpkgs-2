From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Fri, 06 Oct 2023 08:10:53 +0000
Message-ID: <213845.rc1348390031@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1107237694@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1107237694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1348390031
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
> @@ -1,17 +1,25 @@
>  
>  ### Meson {#meson}
>  
> -Overrides the configure phase to run meson to generate Ninja files. To run these files, you should accompany Meson with ninja. By default, `enableParallelBuilding` is enabled as Meson supports parallel building almost everywhere.
> +Overrides the configure, check, and install phases to run `meson setup`, `meson test`, and `meson install`. For a meson-compatible build phase, you should accompany Meson with ninja. By default, `enableParallelBuilding` is enabled as Meson supports parallel building almost everywhere.

Incorporated.
