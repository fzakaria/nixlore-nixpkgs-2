From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evscript: git-47f86f0 -> unstable-2021-06-16
Date: Mon, 21 Jun 2021 09:40:09 +0000
Message-ID: <127621.rc655227120@nixpkgs.nixlore.dev>
In-Reply-To: <127621.patch.4f57b0f3e336@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev> <127621.patch.4f57b0f3e336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621#discussion_r655227120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
> @@ -7,11 +7,11 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

Please set the version to unstable-XXXX-XX-XX where XXXX-XX-XX is the date of the commit.
