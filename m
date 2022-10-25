From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 25 Oct 2022 06:58:08 +0000
Message-ID: <196817.rc1004076814@nixpkgs.nixlore.dev>
In-Reply-To: <196817.patch.7aa3e528bfce@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.patch.7aa3e528bfce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1004076814
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icoextract/default.nix b/pkgs/development/python-modules/icoextract/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "icoextract"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extract icons from Windows PE files";
> +    homepage = "https://github.com/jlu5/icoextract";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bryanasdev000 ];

@SuperSamus don't you want to be added as a maintainer too²?
