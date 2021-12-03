From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Fri, 03 Dec 2021 16:37:56 +0000
Message-ID: <148349.rc762085590@nixpkgs.nixlore.dev>
In-Reply-To: <148349.patch.20aea0a82391@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.patch.20aea0a82391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r762085590
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/f1viewer/default.nix b/pkgs/applications/video/f1viewer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "4pQ8NT0mh3w7naHEHh2w6Csop0uitlWClZ95VlYaPW0=";
> +
> +  meta = with lib; {
> +    description = "TUI for F1TV";
> +    homepage = "https://github.com/SoMuchForSubtlety/f1viewer";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michzappa ];
> +    platforms = platforms.linux ++ platforms.darwin;

Set by buildGoModule
