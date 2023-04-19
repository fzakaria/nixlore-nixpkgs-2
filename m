From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-eid-app: init at 2.2.0
Date: Wed, 19 Apr 2023 02:12:01 +0000
Message-ID: <226942.rc1170733849@nixpkgs.nixlore.dev>
In-Reply-To: <226942.patch.d2bb5407d3df@nixpkgs.nixlore.dev>
References: <226942@nixpkgs.nixlore.dev> <226942.patch.d2bb5407d3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226942#discussion_r1170733849
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/web-eid-app/default.nix b/pkgs/tools/security/web-eid-app/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    gtest
> +    pcsclite
> +    qttranslations
> +  ];
> +
> +  meta = with lib; {
> +    longDescription = ''

Could you add a (short) description as well? search.nixos.org doesn't seem to use the longDescription if a description is absent. e.g. libao/libaosd on https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=libao
