From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Fri, 03 Feb 2023 18:19:16 +0000
Message-ID: <214384.rc1096115583@nixpkgs.nixlore.dev>
In-Reply-To: <214384.patch.81b570789390@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.patch.81b570789390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096115583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -26,7 +26,7 @@
>  , python3
>  , shared-mime-info
>  # https://gitlab.com/virt-viewer/virt-viewer/-/issues/88
> -, spice-gtk_libsoup2
> +, spice-gtk

Would be nice to mention in the commit message that this only works thanks to libgovirt being disabled.
