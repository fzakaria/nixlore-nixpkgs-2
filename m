From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: add patch comment
Date: Tue, 13 Jul 2021 17:41:48 +0000
Message-ID: <130102.rc668980509@nixpkgs.nixlore.dev>
In-Reply-To: <130102.rc668869320@nixpkgs.nixlore.dev>
References: <130102@nixpkgs.nixlore.dev> <130102.rc668869320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130102#discussion_r668980509
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -19,6 +19,7 @@ buildGoModule rec {
>    vendorSha256 = "sha256-HT0dsGniBoQW2Y7MhahDeFvE0nCASoPdzHETju0JuRY=";
>  
>    patches = [
> +    # Skip a test that requires networking to be available to work.

I completely agree. I want to avoid the noise of having the same 'suggestion' over and over on reviews like https://github.com/NixOS/nixpkgs/pull/130091#issuecomment-879101508, though...
