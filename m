From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Thu, 12 Oct 2023 04:31:31 +0000
Message-ID: <231951.rc1356044247@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1272468265@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1272468265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1356044247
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

The ideal world was obtained… !
