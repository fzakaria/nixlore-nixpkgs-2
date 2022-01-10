From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Mon, 10 Jan 2022 16:10:22 +0000
Message-ID: <153896.rc781331081@nixpkgs.nixlore.dev>
In-Reply-To: <153896.rc780688349@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.rc780688349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r781331081
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    pushd $TEMPDIR
> +      cp -r ${bpycv_example_data} example_data
> +      ls example_data
> +      chmod +w -R example_data
> +      blender -b -P ${testScript}
> +    popd
> +  '';
> +

Ok
