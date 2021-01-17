From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 22:32:28 +0000
Message-ID: <108562.rc559248492@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc554430098@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc554430098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559248492
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -185,15 +196,25 @@ in mkDerivation rec {
>      cp test/fntests.log $out/share/octave/${pname}-${version}-fntests.log || true
>    '';
>  
> -  passthru = {
> +  passthru = rec {
> +    octave = self;

Nope. I don't use it anywhere (at least that `nixpkgs-review` shows). So, I have removed it.
