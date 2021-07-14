From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: add patch comment
Date: Wed, 14 Jul 2021 12:11:41 +0000
Message-ID: <130102.rc669554866@nixpkgs.nixlore.dev>
In-Reply-To: <130102.rc668869320@nixpkgs.nixlore.dev>
References: <130102@nixpkgs.nixlore.dev> <130102.rc668869320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130102#discussion_r669554866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -19,6 +19,7 @@ buildGoModule rec {
>    vendorSha256 = "sha256-HT0dsGniBoQW2Y7MhahDeFvE0nCASoPdzHETju0JuRY=";
>  
>    patches = [
> +    # Skip a test that requires networking to be available to work.

Reported: https://github.com/jtojnar/nixpkgs-hammering/issues/117
