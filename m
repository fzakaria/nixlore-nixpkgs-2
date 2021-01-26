From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:15:49 +0000
Message-ID: <110857.rc564590227@nixpkgs.nixlore.dev>
In-Reply-To: <110857.patch.6edb91788431@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.patch.6edb91788431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564590227
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/artyFX/default.nix b/pkgs/applications/audio/artyFX/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "openAVproductions";
>      repo = "openAV-ArtyFX";
> -    rev = "492587461b50d140455aa3c98d915eb8673bebf0";
> +    rev = "8c542627d936a01b1d97825e7f26a8e95633f7aa";

This seems to have a proper release now: https://github.com/openAVproductions/openAV-ArtyFX/releases/tag/release-1.3.1

That is not much more advanced than commit 8c542627d936a01b1d97825e7f26a8e95633f7aa (just 4 commits behind). Could we switch to it instead :thinking: ?
