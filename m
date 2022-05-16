From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: enable checking syntax only
Date: Mon, 16 May 2022 15:01:40 +0000
Message-ID: <172730.rc873837275@nixpkgs.nixlore.dev>
In-Reply-To: <172730.rc872386644@nixpkgs.nixlore.dev>
References: <172730@nixpkgs.nixlore.dev> <172730.rc872386644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172730#discussion_r873837275
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1739,6 +1739,17 @@ in
>        '';

I went the latter route and made `checkConfig` become `either bool (enum ["syntax-only"])`.
