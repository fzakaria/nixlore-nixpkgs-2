From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.6.0
Date: Mon, 19 Jun 2023 07:46:29 +0000
Message-ID: <237912.rc1233656063@nixpkgs.nixlore.dev>
In-Reply-To: <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
References: <237912@nixpkgs.nixlore.dev> <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237912#discussion_r1233656063
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {

Do you think we could add the `platforms` meta attribute?
