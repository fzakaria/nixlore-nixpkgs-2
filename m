From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: In the preface, add link to #chap-contributing
Date: Sat, 09 Jan 2021 12:27:57 +0000
Message-ID: <108481.rc554417552@nixpkgs.nixlore.dev>
In-Reply-To: <108481.rc554287124@nixpkgs.nixlore.dev>
References: <108481@nixpkgs.nixlore.dev> <108481.rc554287124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108481#discussion_r554417552
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.xml b/nixos/doc/manual/contributing-to-this-manual.xml
> @@ -14,9 +14,6 @@ xlink:href="https://github.com/NixOS/nixpkgs">Nixpkgs</link> repository.
>  <screen>
>  <prompt>$ </prompt>cd /path/to/nixpkgs
>  <prompt>$ </prompt>nix-build nixos/release.nix -A manual.x86_64-linux
> +<prompt>$ </prompt>xdg-open ./result/share/doc/nixos/index.html

> i still believe, though, that it's an improvement. people can still just ignore the xdg-open and copy-paste the ./result/ part, just like before.

But now you're assuming that people know what `xdg-open` does. If they don't know that this is a "program to open files", they may even assume that this is something related to the manual build process.

> another suggestion: replace xdg-open to [preferred browser].

I quite like how it is, it is very clear what is happening. Even preferred browser is not ideal considering some of the more strange setups out there (Emacs for example).

BTW, I am just a collaborator of some reviews here, my word is not final so if you want to keep `xdg-open` and wait for another reviewer it is fine too.
