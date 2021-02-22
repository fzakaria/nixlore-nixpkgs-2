From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Mon, 22 Feb 2021 08:17:34 +0000
Message-ID: <103844.rc580054112@nixpkgs.nixlore.dev>
In-Reply-To: <103844.rc555249414@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev> <103844.rc555249414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#discussion_r580054112
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -7,24 +7,28 @@
> [...]
> +  qrcode,
>    qt5,
>    requests,
>    tor,
>    obfs4,
>  }:
>  
>  let

It still serves a purpose: both derivations use `src`
