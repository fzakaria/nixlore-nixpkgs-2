From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 13:43:38 +0000
Message-ID: <188993.rc959605036@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.f2ea09ecbe1f@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.f2ea09ecbe1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959605036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -68,12 +68,12 @@ in
>            like datacenter.  The tiers and order must be the same on all nodes.
>            Including more tiers is better than including fewer. For example:
> 
> -          <literal>
> +          <programlisting>
>                country=us,region=us-west,datacenter=us-west-1b,rack=12

Should the indentation be there, though?
