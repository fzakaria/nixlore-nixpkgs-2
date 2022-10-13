From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Thu, 13 Oct 2022 06:37:25 +0000
Message-ID: <194035.rc994215844@nixpkgs.nixlore.dev>
In-Reply-To: <194035.rc990775076@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.rc990775076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r994215844
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -39,8 +39,8 @@
>              concat('opt-',
>                translate(
>                  attr[@name = 'name']/string/@value,
> -                '*&lt; >[]:',
> -                '_______'
> +                '*&lt; >[]:&quot;',
> +                '________'

ping @roberth
