From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amap: init at 5.4
Date: Mon, 02 Oct 2023 20:47:46 +0000
Message-ID: <258436.rc1343149507@nixpkgs.nixlore.dev>
In-Reply-To: <258436.rc1342205505@nixpkgs.nixlore.dev>
References: <258436@nixpkgs.nixlore.dev> <258436.rc1342205505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258436#discussion_r1343149507
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amap/package.nix b/pkgs/by-name/am/amap/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    libuecc
> +  ];
> +
> +  meta = with lib; {
> +    description = "A next generation scanning tool";
> +    homepage = "https://gitlab.com/kalilinux/packages/amap";
> +    changelog = "https://gitlab.com/packages/amap/-/blob/${src.rev}/CHANGES";
> +    license = licenses.gpl2Only;

I think so, although I don't have experience with packaging custom licensed software. Looks like `nmap` also has a custom license but nixpkgs has it as GPLv2. Overall licenses seem [inconsistent](https://repology.org/project/nmap/information) across distributions.
