From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Building a stdenv package in nix-shell
Date: Thu, 16 Feb 2023 15:00:24 +0000
Message-ID: <216650.rc1108597033@nixpkgs.nixlore.dev>
In-Reply-To: <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
References: <216650@nixpkgs.nixlore.dev> <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216650#discussion_r1108597033
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -95,6 +95,27 @@ installPhase() {
> [...]
> +eval ${unpackPhase:-unpackPhase}
> +cd $sourceRoot
> +eval ${patchPhase:-patchPhase}
> +eval ${configurePhase:-configurePhase}
> +eval ${buildPhase:-buildPhase}
> +```
> +
> +To modify a phase, first print it with


```suggestion
To modify a [phase], first print it with
```

Please link to the phases overview from here. We can expect people to read such things in isolation before even knowing what phases are.
