From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Fri, 02 Dec 2022 08:22:48 +0000
Message-ID: <199363.rc1037890312@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.2d26c5d41ff0@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.2d26c5d41ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1037890312
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -138,82 +138,6 @@
> [...]
> -      <xsl:apply-templates select="." />
> -      <xsl:text> </xsl:text>
> -    </xsl:for-each>
> -    ]
> -  </xsl:template>
> -
> -
> -  <xsl:template match="attrs[attr[@name = '_type' and string[@value = 'literalExpression']]]">

Note there's already a template for `literalExpression` above.
