From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Sat, 13 Nov 2021 14:34:25 +0000
Message-ID: <145011.rc748729468@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r748729468
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -12,6 +12,31 @@ Unfortunately, Nixpkgs currently lacks a way to query available
> [...]
> +    pass-otp
> +  ]))
> +  (
> +    # python3 currently points to python3.9, hence the search in above link
> +    python3.withPackages (ps: with ps; [
> +      requests
> +    ])
> +  )

```suggestion
  # python3 currently points to python3.9, hence the search in above link
  (python3.withPackages (ps: with ps; [
      requests
  ]))
```
