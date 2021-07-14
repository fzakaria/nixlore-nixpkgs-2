From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Wed, 14 Jul 2021 02:24:49 +0000
Message-ID: <129881.rc669233171@nixpkgs.nixlore.dev>
In-Reply-To: <129881.rc667532937@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev> <129881.rc667532937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#discussion_r669233171
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  preBuild = ''
> +    export REGISTRY_TRANSPORT_PROTO_INCLUDES=${ic}/rs/registry/transport/proto
> +    export IC_BASE_TYPES_PROTO_INCLUDES=${ic}/rs/types/base_types/proto
> +    export IC_PROTOBUF_PROTO_INCLUDES=${ic}/rs/protobuf/def
> +    export IC_NNS_COMMON_PROTO_INCLUDES=${ic}/rs/nns/common/proto
> +    export PROTOC=$(which protoc)
> +    export OPENSSL_DIR=${openssl.dev}
> +    export OPENSSL_LIB_DIR=${openssl.out}/lib

This is not a real thing...
