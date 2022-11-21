From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratoolkit: init at 2.11.3
Date: Mon, 21 Nov 2022 11:28:00 +0000
Message-ID: <197575.rc1027896569@nixpkgs.nixlore.dev>
In-Reply-To: <197575.rc1016454004@nixpkgs.nixlore.dev>
References: <197575@nixpkgs.nixlore.dev> <197575.rc1016454004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197575#discussion_r1027896569
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sratoolkit/default.nix b/pkgs/applications/science/biology/sratoolkit/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    bzip2
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  sourceRoot = "./sratoolkit.${version}-ubuntu64/bin";
> +
> +  installPhase = ''
> +    for i in $(ls -p | grep -v / | grep -v remote-fuser ) ;  do

Please review the new version, I don't know if this is really better. The new version has ~100 lines more.
