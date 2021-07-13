From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: add patch comment
Date: Tue, 13 Jul 2021 15:20:51 +0000
Message-ID: <130102.rc668869320@nixpkgs.nixlore.dev>
In-Reply-To: <130102.patch.22812f4becb0@nixpkgs.nixlore.dev>
References: <130102@nixpkgs.nixlore.dev> <130102.patch.22812f4becb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130102#discussion_r668869320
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

This adds 0 new information. It's a good general rule, but here the filename says it all and needs no further explanation.
