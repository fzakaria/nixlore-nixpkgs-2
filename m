From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: init at 2.07
Date: Sat, 07 Nov 2020 07:14:26 +0000
Message-ID: <102939.rc519146677@nixpkgs.nixlore.dev>
In-Reply-To: <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
References: <102939@nixpkgs.nixlore.dev> <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102939#discussion_r519146677
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0yrfpj4ph9f321vqfn1zadv44pqa3ivjq9rx6gsz9hlv50gfaqn1";
> +  };
> +
> +  vendorSha256 = "1ysqagi4y25bi84h5fhkdimnsigy43klf6hrcqn7q75382fb4bzn";
> +
> +  subPackages = [ "weed" ];
> +
> +  meta = with lib; {

New derivations need maintainers. If you are going to proxy future updates to this derivation, you could add yourself as a maintainer.
