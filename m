From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Mon, 08 Jun 2020 14:28:04 +0000
Message-ID: <89209.rc436752071@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r436752071
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +    <section xml:id="module-services-networking-yggdrasil-configuration-container">
> +      <title>Yggdrasil attached Container</title>
> +      <para>
> +A NixOS container attached to the Yggdrasil network via a node running on the
> +host:
> +        <programlisting>
> +let
> +  yggPrefix64 = "&#x2026;";

Even though it's repetitive, I think you should repeat the example `prefix = "310:5217:69c0:9afc"` and the comment from above, and the `services.yggdrasil` configuration for the host, just so it's clear what's necessary in the host configuration to make this container example work.
