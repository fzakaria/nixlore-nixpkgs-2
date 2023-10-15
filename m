From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.14
Date: Sun, 15 Oct 2023 01:19:59 +0000
Message-ID: <260974.rc1359695980@nixpkgs.nixlore.dev>
In-Reply-To: <260974.rc1359695172@nixpkgs.nixlore.dev>
References: <260974@nixpkgs.nixlore.dev> <260974.rc1359695172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260974#discussion_r1359695980
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/litmus/default.nix b/pkgs/tools/misc/litmus/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  autoreconfFlags = [ "-I" "neon/macros" ];
> +
> +  meta = with lib; {
> +    description = "WebDAV server protocol compliance test suite";
> +    homepage = "http://www.webdav.org/neon/litmus/";
> +    license = licenses.gpl2;

also can we set `meta.mainProgram`, assuming it has some main binary?
