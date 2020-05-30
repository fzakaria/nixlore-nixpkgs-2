From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 19:04:35 +0000
Message-ID: <89209.rc432879197@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432879197
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +}
> +</programlisting>
> +  </para>
> +    </section>
> +    <section xml:id="module-services-networking-yggdrasil-configuration-container">
> +      <title>Yggdrasil attached Container</title>
> +      <para>
> +A NixOS container attached to the Yggdrasil network via a node running on the

There is no such thing as a NixOS container. I think it would be less confusing to just call it a container.
