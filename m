From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 13:30:50 +0000
Message-ID: <200756.rc1039607090@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038656588@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038656588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1039607090
X-GitHub-Login: ners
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

I don't understand this suggestion. Why is `postPatch` preferred here, when I'm making the derivation from the ground up?
