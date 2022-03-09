From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polypane: init at 10.0.1
Date: Wed, 09 Mar 2022 16:50:23 +0000
Message-ID: <158159.rc822867187@nixpkgs.nixlore.dev>
In-Reply-To: <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
References: <158159@nixpkgs.nixlore.dev> <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158159#discussion_r822867187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/polypane/default.nix b/pkgs/applications/networking/browsers/polypane/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    name = "${pname}-${version}.AppImage";
> +    sha256 = "eujv99L5svMhDIKHFOfm7sOwNZ4xiUaIsimfOf4BBik=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit pname src version;
> +  };
> +in appimageTools.wrapType2 {

I also wouldn't mind if that would be rec but not required...
