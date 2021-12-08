From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] put all option docs build flavors on equal footing
Date: Wed, 08 Dec 2021 19:45:08 +0000
Message-ID: <147265.rc765194111@nixpkgs.nixlore.dev>
In-Reply-To: <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
References: <147265@nixpkgs.nixlore.dev> <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147265#discussion_r765194111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -189,7 +189,7 @@
>    </xsl:template>
> 
> -  <xsl:template match="derivation">
> +  <xsl:template match="attrs[attr[@name = '_type' and string[@value = 'derivation']]]">

What's this change for?
