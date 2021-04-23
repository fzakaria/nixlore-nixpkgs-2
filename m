From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Convert builders/images/* to markdown
Date: Fri, 23 Apr 2021 19:16:28 +0000
Message-ID: <120231.rc619445172@nixpkgs.nixlore.dev>
In-Reply-To: <120231.patch.228276fbd017@nixpkgs.nixlore.dev>
References: <120231@nixpkgs.nixlore.dev> <120231.patch.228276fbd017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120231#discussion_r619445172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/snaptools.section.md b/doc/builders/images/snaptools.section.md
> @@ -0,0 +1,71 @@
> [...]
> +```
> +
> +`nix-build` this expression and install it with `snap install ./result --dangerous`. `hello` will now be the Snapcraft version of the package.
> +
> +## Build a Graphical Snap {#ssec-pkgs-snapTools-build-a-snap-firefox}
> +
> +Graphical programs require many more integrations with the host. This example uses Firefox as an example, because it is one of the most complicated programs we could package.
> +

Maybe we should add the example anchors as inline anchors:

```suggestion

[]{#ex-snapTools-buildSnap-firefox}
```
