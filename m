From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quake: init 0.3.0
Date: Mon, 27 Dec 2021 14:38:56 +0000
Message-ID: <152339.rc775524642@nixpkgs.nixlore.dev>
In-Reply-To: <152339.r840405415@nixpkgs.nixlore.dev>
References: <152339@nixpkgs.nixlore.dev> <152339.r840405415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152339#discussion_r775524642
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quake/default.nix b/pkgs/applications/misc/quake/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoSha256 = "sha256:1yqj9rq770j116138bqn4ycggy13vvym1cz50myfddb9rjjzafrl";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "A knowledge management meta-framework for geeks.";

```suggestion
    description = "A knowledge management meta-framework for geeks";
```
Descriptions never have full-stops at the end
