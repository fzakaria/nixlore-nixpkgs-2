From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 12:59:17 +0000
Message-ID: <187884.rc952593704@nixpkgs.nixlore.dev>
In-Reply-To: <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r952593704
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -94,6 +94,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  ## Backward Incompatibilities {#sec-release-22.11-incompatibilities}
>  
> +- nixpkgs now requires nix 2.3 or newer.

```suggestion
- Nixpkgs now requires Nix 2.3 or newer.
```

Yes I'm being anal about capitalisation :-)
