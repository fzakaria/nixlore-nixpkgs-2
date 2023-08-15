From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Tue, 15 Aug 2023 14:45:46 +0000
Message-ID: <248581.rc1294693194@nixpkgs.nixlore.dev>
In-Reply-To: <248581.rc1294683909@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev> <248581.rc1294683909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#discussion_r1294693194
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv
> +, AppKit
> +, Security
> +, fetchFromGitLab
> +, rustPlatform
> +, protobuf

the opentelemetry crate. Let me try without it.
