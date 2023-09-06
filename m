From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Wed, 06 Sep 2023 16:32:48 +0000
Message-ID: <253561.rc1317552796@nixpkgs.nixlore.dev>
In-Reply-To: <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1317552796
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, freetype
> +, curl
> +, libglvnd
> +, webkitgtk
> +, pcre
> +}:
> +
> +stdenv.mkDerivation rec {

Use the finalAttrs pattern: https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
