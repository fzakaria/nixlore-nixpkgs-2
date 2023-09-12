From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s6-linux-init: 1.1.1.0 -> 1.1.1.1
Date: Tue, 12 Sep 2023 18:53:17 +0000
Message-ID: <254703.rc1323436938@nixpkgs.nixlore.dev>
In-Reply-To: <254703.patch.9b9847a1a1d4@nixpkgs.nixlore.dev>
References: <254703@nixpkgs.nixlore.dev> <254703.patch.9b9847a1a1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254703#discussion_r1323436938
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/s6-linux-init/default.nix b/pkgs/development/skaware-packages/s6-linux-init/default.nix
> @@ -36,4 +36,15 @@ buildPackage {
>      mv doc $doc/share/doc/s6-linux-init/html
>    '';
>  
> +  passthru = {
> +    tests = {
> +      usage = runCommand "s6-linux-init-usage-test" { } ''

This would fit better into an installCheckPhase
