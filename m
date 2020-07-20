From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Mon, 20 Jul 2020 12:56:37 +0000
Message-ID: <93526.rc457357841@nixpkgs.nixlore.dev>
In-Reply-To: <93526.rc457351103@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.rc457351103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r457357841
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kata-containers/default.nix b/pkgs/applications/virtualization/kata-containers/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +
> +  # default meta
> +  meta = with stdenv.lib; {
> +    homepage = "https://katacontainers.io/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ offline ];

Actually no, this is alias I use, see https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L5971 :smile:
