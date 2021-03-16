From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: init at 0.5.7
Date: Tue, 16 Mar 2021 11:37:29 +0000
Message-ID: <116490.rc595087633@nixpkgs.nixlore.dev>
In-Reply-To: <116490.rc594953566@nixpkgs.nixlore.dev>
References: <116490@nixpkgs.nixlore.dev> <116490.rc594953566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116490#discussion_r595087633
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [ ctypes result ];
> +  checkInputs = [ alcotest ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aantron/luv";
> +    description = "Binding to libuv: cross-platform asynchronous I/O";
> +    license = licenses.lgpl21;

Not sure where the LGPL came from tbh. luv is MIT-licensed like libuv and extra licenses apply because of the vendor.
