From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Tue, 23 Feb 2021 22:39:39 +0000
Message-ID: <114156.rc581441842@nixpkgs.nixlore.dev>
In-Reply-To: <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev> <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r581441842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bdfresize/default.nix b/pkgs/tools/misc/bdfresize/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  patches = [ ./remove-malloc-declaration.patch ];
> +
> +  meta = with lib; {
> +    description = "Tool to resize BDF fonts";
> +    homepage = "http://openlab.ring.gr.jp/efont/dist/tools/bdfresize/";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
