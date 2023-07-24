From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 16:04:31 +0000
Message-ID: <231951.rc1272468265@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1272468265
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    binutils-unwrapped
> +    sbsigntool
> +  ];
> +
> +  passthru.stub = (lanzaboote-stub.override {

In the ideal world, I should just do `uefiPkgs.lanzaboote-stub`, what do you think @amjoseph-nixpkgs ?
