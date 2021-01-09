From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: In the preface, add link to #chap-contributing
Date: Sat, 09 Jan 2021 10:27:11 +0000
Message-ID: <108481.rc554356422@nixpkgs.nixlore.dev>
In-Reply-To: <108481.rc554287124@nixpkgs.nixlore.dev>
References: <108481@nixpkgs.nixlore.dev> <108481.rc554287124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108481#discussion_r554356422
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.xml b/nixos/doc/manual/contributing-to-this-manual.xml
> @@ -14,9 +14,6 @@ xlink:href="https://github.com/NixOS/nixpkgs">Nixpkgs</link> repository.
>  <screen>
>  <prompt>$ </prompt>cd /path/to/nixpkgs
>  <prompt>$ </prompt>nix-build nixos/release.nix -A manual.x86_64-linux
> +<prompt>$ </prompt>xdg-open ./result/share/doc/nixos/index.html

my reasoning was that having something that works at most places, or can be made to work easily, is much better than not having something that can be easily copy-pasted.

otherwise it's just a relative path that the browser cannot even open in its URL bar when copy-pasted.
