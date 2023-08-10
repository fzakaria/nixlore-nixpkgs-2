From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.protobuf: fix build after updating protobuf to 3.23.4
Date: Thu, 10 Aug 2023 07:29:11 +0000
Message-ID: <248231.rc1289681672@nixpkgs.nixlore.dev>
In-Reply-To: <248231.rc1289541043@nixpkgs.nixlore.dev>
References: <248231@nixpkgs.nixlore.dev> <248231.rc1289541043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248231#discussion_r1289681672
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -93,6 +93,8 @@ let
>            protobuf = self;
>          });
>        };
> +
> +      inherit abseil-cpp;

Got it, that makes sense. Thank you for clarifying.
