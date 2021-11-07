From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Sun, 07 Nov 2021 21:38:13 +0000
Message-ID: <145011.rc744319894@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r744319894
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -12,6 +12,29 @@ Unfortunately, Nixpkgs currently lacks a way to query available
> [...]
> +  foo
> +  bar
> +  (
> +    pass-nodmenu.withExtensions (exts: [
> +      exts.pass-audit
> +      exts.pass-otp
> +    ])
> +  )

```suggestion
  (pass-nodmenu.withExtensions (exts: [
    exts.pass-audit
    exts.pass-otp
  ]))
```
looks better
