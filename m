From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:09:58 +0000
Message-ID: <201562.rc1054990317@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.8dff9f64ecb3@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.8dff9f64ecb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054990317
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -476,6 +476,7 @@ in {
>    image-contents = handleTest ./image-contents.nix {};
>    orangefs = handleTest ./orangefs.nix {};
>    os-prober = handleTestOn ["x86_64-linux"] ./os-prober.nix {};
> +  osquery = handleTestOn ["x86_64-linux"] ./osquery.nix {};

aarch64-linux, aarch64-darwin, x86_64-darwin are unsupported? if so, please mark it in the package too if it's relevant.
