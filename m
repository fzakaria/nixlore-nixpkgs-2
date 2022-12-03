From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Sat, 03 Dec 2022 01:14:41 +0000
Message-ID: <200756.rc1038656588@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.b4de066228e2@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.b4de066228e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1038656588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-java/default.nix b/pkgs/development/tools/protoc-gen-grpc-java/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "grpc-java";
> +    rev = "v${version}";
> +    sha256 = "sha256-06jBntoyYCQNNGr1hMgBGtc+tGYQUoPqHdTvHMm54rI=";
> +  };
> +
> +  sourceRoot = "source/compiler/src/java_plugin/cpp";
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
