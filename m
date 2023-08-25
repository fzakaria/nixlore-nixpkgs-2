From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark: init at unstable-2023-08-22
Date: Fri, 25 Aug 2023 18:54:38 +0000
Message-ID: <251208.rc1306040250@nixpkgs.nixlore.dev>
In-Reply-To: <251208.rc1304901022@nixpkgs.nixlore.dev>
References: <251208@nixpkgs.nixlore.dev> <251208.rc1304901022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251208#discussion_r1306040250
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bark/default.nix b/pkgs/tools/audio/bark/default.nix
> @@ -0,0 +1,29 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, pkg-config
> +, alsa-lib
> +, speexdsp
> +}:
> +rustPlatform.buildRustPackage {

Feel free to dismiss this if you want :)

But you will still have to fix the ~`vendorHash`~ `cargoHash` and update your commit message from
`bark: init at 2023-08-24` to
`bark: init at unstable-2023-08-22`
