From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: link to sources
Date: Sun, 27 Sep 2020 07:34:55 +0000
Message-ID: <98563.rc495541052@nixpkgs.nixlore.dev>
In-Reply-To: <98563.rc495469885@nixpkgs.nixlore.dev>
References: <98563@nixpkgs.nixlore.dev> <98563.rc495469885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98563#discussion_r495541052
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manual-contrib/manual-contrib.xml b/nixos/doc/manual/manual-contrib/manual-contrib.xml
> @@ -0,0 +1,13 @@
> [...]
> +          version="5.0"
> +          xml:id="ch-manual-contrib">
> + <title>Contributing to this manual</title>
> + <para>
> +  The NixOS manual is maintained as part of the
> +  <link xlink:href="https://github.com/nixos/nixpkgs">nixpkgs</link> collection.
> +  You can find the sources and documentation on how to build them in
> +  the <link xlink:href="https://github.com/nixos/nixpkgs/tree/master/nixos/doc/manual">nixos/doc/manual</link> directory.

I think it's nice to keep it in the README - to make a contribution you'll have to check out the nixpkgs collection anyway, and once you know where to find it having the exact command right there instead of having to look at the docs themselves is more convenient.
