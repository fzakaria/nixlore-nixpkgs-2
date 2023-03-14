From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Tue, 14 Mar 2023 00:23:09 +0000
Message-ID: <200756.rc1134744240@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.b4de066228e2@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.b4de066228e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1134744240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-java/default.nix b/pkgs/development/tools/protoc-gen-grpc-java/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +
> +  # we must use a fixed version, as later version of protobuf renamed
> +  #   /include/google/protobuf/compiler/java/java_names.h
> +  # to
> +  #   /include/google/protobuf/compiler/java/names.h

Is it only a rename? Then a fix might be easy.
