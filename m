From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-batch: init at 0.3.0
Date: Sun, 10 Jan 2021 16:39:10 +0000
Message-ID: <108951.rc554591860@nixpkgs.nixlore.dev>
In-Reply-To: <108951.patch.509cd74e49cf@nixpkgs.nixlore.dev>
References: <108951@nixpkgs.nixlore.dev> <108951.patch.509cd74e49cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108951#discussion_r554591860
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/sub-batch/default.nix b/pkgs/applications/video/sub-batch/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "631bd6e2d931f8a8e12798f4b6460739a14bcfff";
> +    sha256 = "sha256-424e40v2LBxlmgDKxvsT/iuUn/IKWPKMwih0cSQ5sFE=";
> +  };
> +
> +  cargoSha256 = "sha256-l+BTF9PGb8bG8QHhNCoBsrsVX8nlRjPlaea1ESFfMW0=";
> +
> +  meta = with stdenv.lib; {
> +    description = "Match and rename subtitle files to video files and perform other batch operations on subtitle files.";

```suggestion
    description = "Match and rename subtitle files to video files and perform other batch operations on subtitle files";
```

see [Standard meta-attributes](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes)
