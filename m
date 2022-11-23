From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.10 -> 0.56.12
Date: Wed, 23 Nov 2022 08:21:28 +0000
Message-ID: <199174.rc1030139861@nixpkgs.nixlore.dev>
In-Reply-To: <199174.patch.6e12036721c8@nixpkgs.nixlore.dev>
References: <199174@nixpkgs.nixlore.dev> <199174.patch.6e12036721c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199174#discussion_r1030139861
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "551bf68c694927839c3add25a2512f880902ee9b";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.10"; # Do not forget to update `rev` above
> +  version = "0.56.12"; # Do not forget to update `rev` above

We have to change the `rev` above. Can someone with push rights to the PR fix that or do we have to create a new one?
