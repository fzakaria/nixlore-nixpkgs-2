From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: add version test
Date: Tue, 20 Jun 2023 10:32:55 +0000
Message-ID: <238722.rc1235070060@nixpkgs.nixlore.dev>
In-Reply-To: <238722.rc1235050182@nixpkgs.nixlore.dev>
References: <238722@nixpkgs.nixlore.dev> <238722.rc1235050182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238722#discussion_r1235070060
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -34,6 +42,11 @@ buildGoModule rec {
>        --zsh  <(${emulator} $out/bin/hugo completion zsh)
>    '';
> 
> +  passthru.tests.version = testers.testVersion {
> +    package = hugo;
> +    command = "hugo version";

Huh, I could've sworn I tested that :confused:
