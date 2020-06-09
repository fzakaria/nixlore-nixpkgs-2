From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Tue, 09 Jun 2020 16:51:16 +0000
Message-ID: <89209.rc437576852@nixpkgs.nixlore.dev>
In-Reply-To: <89209.rc436752071@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.rc436752071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r437576852
X-GitHub-Login: ghost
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

Right.
