From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Sun, 08 Oct 2023 14:58:30 +0000
Message-ID: <258409.rc1349710119@nixpkgs.nixlore.dev>
In-Reply-To: <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev> <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#discussion_r1349710119
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -29,15 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "protocolbuffers";
>      repo = "protobuf";
>      rev = "v${version}";
> -    inherit sha256;
> +    sha256 = hash;

```suggestion
    inherit hash;
```
