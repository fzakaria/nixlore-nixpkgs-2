From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-delta-ingest: init at git-2021-12-08
Date: Thu, 09 Dec 2021 20:47:35 +0000
Message-ID: <149696.rc766142470@nixpkgs.nixlore.dev>
In-Reply-To: <149696.patch.16f195c00186@nixpkgs.nixlore.dev>
References: <149696@nixpkgs.nixlore.dev> <149696.patch.16f195c00186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149696#discussion_r766142470
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafka-delta-ingest/default.nix b/pkgs/development/tools/kafka-delta-ingest/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl
> +  ];
> +
> +  buildFeatures = [ "dynamic-linking" ];

Is this a rust thing?
