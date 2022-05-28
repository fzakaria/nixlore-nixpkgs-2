From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Sat, 28 May 2022 21:29:53 +0000
Message-ID: <174759.rc884180499@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc883185800@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc883185800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r884180499
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -0,0 +1,83 @@
> [...]
> +    '';
> +    sha256 = {
> +      "us" = "17ce077343c6133f8c9f2d6d6d9a4ab62c8cd2aa57c40aea1f490b4c8bb21d91";
> +      "eu" = "c792e5ebcba34c8d98c0c44cf29747c8ee67e7b907fcc77887f9ff2523f80572";
> +      "jp" = "9cf7a80db321b07a8d461fe536c02c87b7412433953891cdec9191bfad2db317";
> +    }.${region};
> +  }
> +} @ attrs:

These are used for `meta` and `nativeBuildInputs`, see the comment above.
