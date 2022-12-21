From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Wed, 21 Dec 2022 00:19:41 +0000
Message-ID: <206951.rc1053865946@nixpkgs.nixlore.dev>
In-Reply-To: <206951.patch.44c6fdabc24d@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev> <206951.patch.44c6fdabc24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#discussion_r1053865946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -0,0 +1,60 @@
> +# darwin.builder {#sec-darwin-builder}
> +
> +`darwin.builder` provides a way to bootstrap a Linux builder on a macOS machine.
> +
> +This requires macOS version 12.4 or later.
> +
> +This also requires that port 22 on your machine is free (since Nix does not
> +permit specifying a non-default SSH port for builders).

You should be able to change this via the root's ssh_config
