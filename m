From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkade: 0.9.23 -> 0.9.26
Date: Thu, 10 Aug 2023 11:37:26 +0000
Message-ID: <248294.rc1289990842@nixpkgs.nixlore.dev>
In-Reply-To: <248294.patch.b4783e277b5d@nixpkgs.nixlore.dev>
References: <248294@nixpkgs.nixlore.dev> <248294.patch.b4783e277b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248294#discussion_r1289990842
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/arkade/default.nix b/pkgs/applications/networking/cluster/arkade/default.nix
> @@ -52,6 +52,6 @@ buildGoModule rec {
>      homepage = "https://github.com/alexellis/arkade";
>      description = "Open Source Kubernetes Marketplace";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ welteki techknowlogick ];
> +    maintainers = with maintainers; [ welteki techknowlogick qjoly ];

Reword the commit log to include in the body  `Also, add qjoly as maintainer`.
