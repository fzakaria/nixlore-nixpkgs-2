From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: support cross
Date: Fri, 10 Mar 2023 15:06:52 +0000
Message-ID: <217701.rc1132495767@nixpkgs.nixlore.dev>
In-Reply-To: <217701.rc1131689637@nixpkgs.nixlore.dev>
References: <217701@nixpkgs.nixlore.dev> <217701.rc1131689637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217701#discussion_r1132495767
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -9,15 +9,16 @@
>  , help2man
>  , systemd
>  , bash-completion
> -, withIntrospection ? stdenv.hostPlatform == stdenv.buildPlatform

https://github.com/NixOS/nixpkgs/pull/220499
