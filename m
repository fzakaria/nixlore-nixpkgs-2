From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kiwix: fix and update
Date: Thu, 01 Apr 2021 15:30:19 +0000
Message-ID: <117851.rc605750248@nixpkgs.nixlore.dev>
In-Reply-To: <117851.rc602837251@nixpkgs.nixlore.dev>
References: <117851@nixpkgs.nixlore.dev> <117851.rc602837251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117851#discussion_r605750248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mustache-hpp/default.nix b/pkgs/development/libraries/mustache-hpp/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/include
> +    cp ../mustache.hpp $out/include
> +  '';
> +
> +  meta = with lib; {
> +    description = "Mustache text templates for modern C++";
> +    homepage = "https://github.com/kainjow/Mustache";
> +    license = licenses.boost;

Please do not resolve conversations which obviously are not resolved.
