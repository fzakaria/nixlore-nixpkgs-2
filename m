From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 1.5 -> 2.0.2
Date: Tue, 08 Feb 2022 20:56:49 +0000
Message-ID: <158706.rc802051242@nixpkgs.nixlore.dev>
In-Reply-To: <158706.patch.640223160761@nixpkgs.nixlore.dev>
References: <158706@nixpkgs.nixlore.dev> <158706.patch.640223160761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158706#discussion_r802051242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -1,76 +1,82 @@
> [...]
> +  postInstall = ''
> +    glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
>    meta = with lib; {
>      homepage = "https://gitlab.gnome.org/World/Fragments";
> -    description = "A GTK3 BitTorrent Client";
> +    description = "Fragments is an easy to use BitTorrent client for the GNOME desktop environment.";

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

```suggestion
    description = "Easy to use BitTorrent client for the GNOME desktop environment";
```
