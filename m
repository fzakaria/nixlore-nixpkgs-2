From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Tue, 19 Jan 2021 01:08:56 +0000
Message-ID: <109768.rc559856027@nixpkgs.nixlore.dev>
In-Reply-To: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r559856027
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -52,12 +52,24 @@ in
> [...]
> -          # Agrees with `StateDirectory = "nomad"` set below.
>            data_dir = "/var/lib/nomad";
>          };
>          description = ''
>            Configuration for Nomad. See the <link xlink:href="https://www.nomadproject.io/docs/configuration">documentation</link>
>            for supported values.
> +
> +          Notes about `data_dir`:

See comments about this not being markup.
