From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2023-04-14 -> unstable-2023-09-30
Date: Tue, 03 Oct 2023 10:10:16 +0000
Message-ID: <258661.rc1343855745@nixpkgs.nixlore.dev>
In-Reply-To: <258661.patch.bb5ab0afcfa1@nixpkgs.nixlore.dev>
References: <258661@nixpkgs.nixlore.dev> <258661.patch.bb5ab0afcfa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258661#discussion_r1343855745
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -61,9 +78,9 @@ stdenv.mkDerivation {
>    ++ cubeb.passthru.backendLibs;
>  
>    cmakeFlags = [
> -    "-DUSE_DRMKMS=ON"

If I'm not mistaken, with that removed, `mesa` can be removed from the dependencies.
