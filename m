From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wleave: init at 0.3.0
Date: Fri, 01 Sep 2023 02:55:01 +0000
Message-ID: <251072.rc1312478472@nixpkgs.nixlore.dev>
In-Reply-To: <251072.patch.78f222eafa6b@nixpkgs.nixlore.dev>
References: <251072@nixpkgs.nixlore.dev> <251072.patch.78f222eafa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251072#discussion_r1312478472
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wleave/default.nix b/pkgs/tools/wayland/wleave/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "wleave";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AMNatty";
> +    repo = pname;

```suggestion
    repo = "wleave";
```
