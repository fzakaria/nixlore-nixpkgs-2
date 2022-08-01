From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.4 -> 0.56.10
Date: Mon, 01 Aug 2022 07:00:27 +0000
Message-ID: <183859.rc934197368@nixpkgs.nixlore.dev>
In-Reply-To: <183859.patch.af9f6cf68d2f@nixpkgs.nixlore.dev>
References: <183859@nixpkgs.nixlore.dev> <183859.patch.af9f6cf68d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183859#discussion_r934197368
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "51c79060fc1433233eb43842de564f0f2e47be86";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.4"; # Do not forget to update `rev` above
> +  version = "0.56.8"; # Do not forget to update `rev` above

The `rev` above would need a change as well :upside_down_face:
