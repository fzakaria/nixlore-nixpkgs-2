From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Wed, 24 Feb 2021 13:19:49 +0000
Message-ID: <105910.rc581951999@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r581951999
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -425,6 +449,21 @@
> [...]
> +   <varlistentry>
> +    <term>
> +     <option>--generation</option> <replaceable>generation</replaceable>
> +    </term>
> +    <listitem>
> +     <para>
> +      Instead of building a new configuration as specified by
> +      <filename>/etc/nixos/configuration.nix</filename>, roll back to a

nit: `switch` is probably more appropriate terminology here (instead of `roll back`), since the generation could very well be the currently active one, if it was added with `nixos-rebuild boot`.
