From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Fri, 05 Aug 2022 22:06:58 +0000
Message-ID: <183051.rc939347194@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc930583779@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc930583779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939347194
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -165,14 +172,14 @@ let
>        # "com_github_googleapis_googleapis"
>        # "com_github_googlecloudplatform_google_cloud_cpp"
>        "com_github_grpc_grpc"
> -      "com_google_protobuf"
> +      # Fails with the error: /build/output/external/com_google_protobuf/BUILD.bazel:50:8: in cmd attribute of genrule rule @com_google_protobuf//:link_proto_files: $(PROTOBUF_INCLUDE_PATH) not defined
> +      # "com_google_protobuf"

That's a bummer, thanks for taking a good stab at it!
