From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Tue, 06 Jun 2023 20:33:27 +0000
Message-ID: <145011.rc1220297589@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r1220297589
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -12,6 +12,29 @@ Unfortunately, Nixpkgs currently lacks a way to query available
>  configuration options.
>  :::
>  
> +::: {.note}
> +However, many packages in the `nix` store come with extensions one might add.
> +Examples include:
> +- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
> +- [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)

```suggestion
- [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
```

Follow the order of the example in the list
