From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Parse as CommonMark
Date: Mon, 07 Jun 2021 02:35:59 +0000
Message-ID: <125838.rc646236424@nixpkgs.nixlore.dev>
In-Reply-To: <125838.patch.6ecc641d087d@nixpkgs.nixlore.dev>
References: <125838@nixpkgs.nixlore.dev> <125838.patch.6ecc641d087d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125838#discussion_r646236424
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/snaptools.section.md b/doc/builders/images/snaptools.section.md
> @@ -14,7 +14,7 @@ Currently, `makeSnap` does not support creating GUI stubs.
>  
>  The following expression packages GNU Hello as a Snapcraft snap.
>  
> -```{#ex-snapTools-buildSnap-hello .nix}
> +``` {#ex-snapTools-buildSnap-hello .nix}

mmdoc doesn't support this kind of thing
