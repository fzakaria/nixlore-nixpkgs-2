From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Mon, 15 Mar 2021 16:13:07 +0000
Message-ID: <111975.rc594477452@nixpkgs.nixlore.dev>
In-Reply-To: <111975.rc594453284@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.rc594453284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r594477452
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -62,6 +64,7 @@ let
>        srcs.rules_cc
>        srcs.rules_java
>        srcs.rules_proto
> +      srcs.com_google_protobuf

`with srcs;` is not a net improvement IMO so I'll let it be.
