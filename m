From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Wed, 12 Aug 2020 23:00:07 +0000
Message-ID: <94820.rc469593337@nixpkgs.nixlore.dev>
In-Reply-To: <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev> <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#discussion_r469593337
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postPatch = ''
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "XMPP and SMS messaging via libpurple and Modemmanager";

ModemManager
