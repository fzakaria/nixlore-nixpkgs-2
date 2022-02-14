From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.0 -> 0.56.1
Date: Mon, 14 Feb 2022 08:27:31 +0000
Message-ID: <159760.rc805599545@nixpkgs.nixlore.dev>
In-Reply-To: <159760.patch.f8df8821280a@nixpkgs.nixlore.dev>
References: <159760@nixpkgs.nixlore.dev> <159760.patch.f8df8821280a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159760#discussion_r805599545
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "0665cd322b11bb40c2774776de765c38d8104bed";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.0"; # Do not forget to update `rev` above
> +  version = "0.56.1"; # Do not forget to update `rev` above

We have to change the `rev` above as well :)
