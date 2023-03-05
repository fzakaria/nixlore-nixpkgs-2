From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: add smoke-test
Date: Sun, 05 Mar 2023 21:25:41 +0000
Message-ID: <215464.rc1125736929@nixpkgs.nixlore.dev>
In-Reply-To: <215464.rc1125498206@nixpkgs.nixlore.dev>
References: <215464@nixpkgs.nixlore.dev> <215464.rc1125498206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215464#discussion_r1125736929
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spamassassin/default.nix b/pkgs/servers/mail/spamassassin/default.nix
> @@ -40,6 +50,14 @@ perlPackages.buildPerlPackage rec {
>      done
>    '';
>  
> +  passthru.tests.smoke-test = runCommand "spamassassin-smoke-test" { } ''
> +    ${spamassassin}/bin/sa-compile \

Applied.
