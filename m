From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-download-manager: init at 0.1.2
Date: Mon, 18 Dec 2023 19:48:08 +0000
Message-ID: <245900.rc1430581610@nixpkgs.nixlore.dev>
In-Reply-To: <245900.patch.adfa9c95b2c0@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev> <245900.patch.adfa9c95b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900#discussion_r1430581610
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  ] ++ lib.optionals withDocumentation [
> +    doxygen
> +    graphviz
> +  ];
> +
> +  buildInputs = [
> +    boost
> +    cmake-extras

should this go in native build inputs?
