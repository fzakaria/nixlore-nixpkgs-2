From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: In the preface, add link to #chap-contributing
Date: Sat, 09 Jan 2021 12:01:08 +0000
Message-ID: <108481.rc554404002@nixpkgs.nixlore.dev>
In-Reply-To: <108481.rc554287124@nixpkgs.nixlore.dev>
References: <108481@nixpkgs.nixlore.dev> <108481.rc554287124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108481#discussion_r554404002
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

another suggestion: replace `xdg-open` with `[preferred browser]`.
