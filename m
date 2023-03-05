From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Sun, 05 Mar 2023 22:51:27 +0000
Message-ID: <218776.rc1125749637@nixpkgs.nixlore.dev>
In-Reply-To: <218776.rc1122978538@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.rc1122978538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1125749637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,40 @@ rec {
> [...]
> +    Attention:
> +      There is a completely different function
> +      'lib.foldAttrs'
> +      which has a very similiar name, but is very different.
> +
> +    Example:
> +      foldlAttrs
> +        ({ sum, names }: name: value: {

lgtm
