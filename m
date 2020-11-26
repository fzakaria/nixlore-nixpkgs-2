From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Thu, 26 Nov 2020 12:36:53 +0000
Message-ID: <105021.rc531000322@nixpkgs.nixlore.dev>
In-Reply-To: <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r531000322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,119 @@
> [...]
> +bowerComponents = buildBowerComponents {
> +  name = "my-web-app";
> +  generated = ./bower-packages.nix; <co xml:id="ex-buildBowerComponents-1" />
> +  src = myWebApp; <co xml:id="ex-buildBowerComponents-2" />
> +};
> +```
> +
> +In [Example 15.2, "buildBowerComponents"](#ex-buildBowerComponents) the following arguments are of special significance to the function:

Since we no longer have semantically marked examples, there is no counter.

We should probably either change the link label to `"buildBowerComponents" example`, or use a cross-reference `<xref linkend="ex-buildBowerComponents"/>` as before.
