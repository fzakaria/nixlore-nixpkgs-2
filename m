From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 19:01:00 +0000
Message-ID: <89209.rc432878977@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.72333242dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432878977
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +  <para>
> +Yggdrasil is an early-stage implementation of a fully end-to-end encrypted
> +IPv6 network. It is lightweight, self-arranging, supported on multiple
> +platforms and allows pretty much any IPv6-capable application to communicate
> +securely with other Yggdrasil nodes.
> +</para>
> +  <para>
> +When enabled the Yggdrasil service creates a tun device with a unique IPv6 in

```suggestion
When enabled, the Yggdrasil service creates a tun device with a unique IPv6 address in
```
