From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: In the preface, add link to #chap-contributing
Date: Sat, 09 Jan 2021 04:03:56 +0000
Message-ID: <108481.rc554287124@nixpkgs.nixlore.dev>
In-Reply-To: <108481.patch.d5b7f7bcf29a@nixpkgs.nixlore.dev>
References: <108481@nixpkgs.nixlore.dev> <108481.patch.d5b7f7bcf29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108481#discussion_r554287124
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

I don't know if I like this change, since this would only work in Linux OS, and even them not all of them (not necessary everyone has `xdg-open` installed). macOS users are out of lucky.
