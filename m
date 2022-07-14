From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 18:07:34 +0000
Message-ID: <169497.rc921439616@nixpkgs.nixlore.dev>
In-Reply-To: <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921439616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -0,0 +1,108 @@
> [...]
> +        url = "https://github.com/protocolbuffers/protobuf/commit/a7324f88e92bc16b57f3683403b6c993bf68070b.patch";
> +        sha256 = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
> +      })
> +    ];
> +
> +    nativeBuildInputs = [
> +      cmake
> +      buildPackages.which

```suggestion
      which
```
Why are we not doing this?
