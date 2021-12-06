From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.55.0 -> 0.55.1
Date: Mon, 06 Dec 2021 14:43:37 +0000
Message-ID: <149027.rc763070237@nixpkgs.nixlore.dev>
In-Reply-To: <149027.patch.f8c33483aaaa@nixpkgs.nixlore.dev>
References: <149027@nixpkgs.nixlore.dev> <149027.patch.f8c33483aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149027#discussion_r763070237
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "dc78b39a6ff0a1a94a29fa0fd72bcbe5d95004be";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.55.0"; # Do not forget to update `rev` above
> +  version = "0.55.1"; # Do not forget to update `rev` above

Please update the rev above too.
