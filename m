From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 06 Jul 2023 08:05:37 +0000
Message-ID: <201562.rc1254085932@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054990317@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054990317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1254085932
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -476,6 +476,7 @@ in {
>    image-contents = handleTest ./image-contents.nix {};
>    orangefs = handleTest ./orangefs.nix {};
>    os-prober = handleTestOn ["x86_64-linux"] ./os-prober.nix {};
> +  osquery = handleTestOn ["x86_64-linux"] ./osquery.nix {};

Let's start with `x86_64-linux`
