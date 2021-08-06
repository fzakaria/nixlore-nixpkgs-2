From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Fri, 06 Aug 2021 08:03:16 +0000
Message-ID: <132819.rc684032760@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r684032760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "An easy to use BitTorrent client which follows the GNOME HIG and includes well thought-out features";
> +    homepage = https://gitlab.gnome.org/World/Fragments;
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
