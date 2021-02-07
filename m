From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b4: init at 0.6.2
Date: Sun, 07 Feb 2021 02:05:10 +0000
Message-ID: <112244.rc571516499@nixpkgs.nixlore.dev>
In-Reply-To: <112244.patch.425d6c7cb997@nixpkgs.nixlore.dev>
References: <112244@nixpkgs.nixlore.dev> <112244.patch.425d6c7cb997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112244#discussion_r571516499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/b4/default.nix b/pkgs/development/tools/b4/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    # These may be required in the future for other patch attestation features
> +    #pycryptodomex~=3.9.9
> +    #PyNaCl
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://git.kernel.org/pub/scm/utils/b4/b4.git/about";
> +    license = licenses.gpl2;

gpl2Plus or gpl2Only?
