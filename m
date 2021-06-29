From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.8.0 -> 0.8.1
Date: Tue, 29 Jun 2021 21:52:05 +0000
Message-ID: <128638.rc660989030@nixpkgs.nixlore.dev>
In-Reply-To: <128638.patch.82dad6764acb@nixpkgs.nixlore.dev>
References: <128638@nixpkgs.nixlore.dev> <128638.patch.82dad6764acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128638#discussion_r660989030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -40,17 +40,17 @@ let
> [...]
>      repo = pname;
>      inherit rev;
> -    hash = "sha256:09q1bfgsp6j8l8wv2abgibndwfkg2w3nm4dif4qgdkd52fdg0kc5";
> +    hash = "sha256:1lrv0q191rhdqk316557qk2a6b00vrf07j1g63ri6mp8ad1g8gk3";
>    };
>  
> -  cargoSha256 = "sha256:0y2r4980dyajf2ql9vb2jxcsn0a2q0gd3f8v932fgjqw13ysmi0s";
> +  cargoSha256 = "sha256:0fx7m1ci4zak7sm71kdiaj2l29rlqax15hd424i9yn4aj1bd358b";

```suggestion
  cargoSha256 = "0fx7m1ci4zak7sm71kdiaj2l29rlqax15hd424i9yn4aj1bd358b";
```
