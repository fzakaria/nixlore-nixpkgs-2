From: "airwoodix" <airwoodix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wavedrom: init at 2.0.3.post2
Date: Sat, 11 Sep 2021 11:31:53 +0000
Message-ID: <137313.rc706601803@nixpkgs.nixlore.dev>
In-Reply-To: <137313.rc706595830@nixpkgs.nixlore.dev>
References: <137313@nixpkgs.nixlore.dev> <137313.rc706595830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137313#discussion_r706601803
X-GitHub-Login: airwoodix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavedrom/default.nix b/pkgs/development/python-modules/wavedrom/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    xmldiff
> +    pillow
> +    cairosvg
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|use_scm_version=True|version="${version}"|' setup.py
> +  '';

Thanks for the hint! Fixed in b0555f0.
