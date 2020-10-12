From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: init at 0.4.0
Date: Mon, 12 Oct 2020 23:05:03 +0000
Message-ID: <99412.rc503577107@nixpkgs.nixlore.dev>
In-Reply-To: <99412.patch.fa4c32628d84@nixpkgs.nixlore.dev>
References: <99412@nixpkgs.nixlore.dev> <99412.patch.fa4c32628d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99412#discussion_r503577107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/starboard/default.nix b/pkgs/applications/networking/cluster/starboard/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=v${version}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Kubernetes-native security tool kit.";
> +    longDescription = ''

Fit the longDescription within the 80 characters limit.
