From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Tue, 06 Jun 2023 20:33:02 +0000
Message-ID: <145011.rc1220297103@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r1220297103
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

```suggestion
Alternatively, many packages come with extensions one might add.
```

Not sure why "however", as I wouldn't read this as directly related to the warning but rather to the regular prose. Also while I think this may refer to Nixpkgs, calling it Nix store (as in App Store) would be grossly misleading.
