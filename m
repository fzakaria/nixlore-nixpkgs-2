From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Wed, 02 Dec 2020 01:42:21 +0000
Message-ID: <93196.rc533839772@nixpkgs.nixlore.dev>
In-Reply-To: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.patch.88613862a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r533839772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -35,20 +36,22 @@ let
>      gnome3 = { bin = "gnome3"; flag = "gnome3"; buildInputs = [ gcr ]; nativeBuildInputs = [ wrapGAppsHook ]; };
>      qt = { bin = "qt"; flag = "qt"; buildInputs = [ qtbase ]; nativeBuildInputs = [ wrapQtAppsHook ]; };
>      emacs = { bin = "emacs"; flag = "emacs"; buildInputs = []; };
> +    efl = { bin = "efl"; flag = "efl"; buildInputs = [ pkgs.enlightenment.efl ]; };

This does not evaluate.
