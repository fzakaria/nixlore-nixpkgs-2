From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mat2: fix nautilus-extension
Date: Mon, 31 Jan 2022 17:17:26 +0000
Message-ID: <157544.rc795891132@nixpkgs.nixlore.dev>
In-Reply-To: <157544.patch.aca79695b924@nixpkgs.nixlore.dev>
References: <157544@nixpkgs.nixlore.dev> <157544.patch.aca79695b924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157544#discussion_r795891132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -47,6 +47,11 @@ buildPythonPackage rec {
>      ./executable-name.patch
>      # hardcode path to mat2 executable
>      ./tests.patch
> +    # fix gmenu path

Comment should be updated to something “Fix gobject-introspection typelib path for Nautilus extension”
