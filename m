From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: link to sources
Date: Sat, 26 Sep 2020 15:56:47 +0000
Message-ID: <98563.rc495469885@nixpkgs.nixlore.dev>
In-Reply-To: <98563.patch.5fe818329d4c@nixpkgs.nixlore.dev>
References: <98563@nixpkgs.nixlore.dev> <98563.patch.5fe818329d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98563#discussion_r495469885
X-GitHub-Login: doronbehar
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

Maybe instead of this, we should transfer the not too long contents of the README from there to here, and put in the README instead:
```
Transferred to: <URL>
```
?

It should save future contributors a few clicks.
