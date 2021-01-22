From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsyncd: build on darwin
Date: Fri, 22 Jan 2021 11:27:49 +0000
Message-ID: <109981.rc562568906@nixpkgs.nixlore.dev>
In-Reply-To: <109981.rc562140316@nixpkgs.nixlore.dev>
References: <109981@nixpkgs.nixlore.dev> <109981.rc562140316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109981#discussion_r562568906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
> @@ -37,7 +41,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/axkibe/lsyncd";
>      description = "A utility that synchronizes local directories with remote targets";
>      license = licenses.gpl2;

I still saw it and if we want to remove the old licenses we need to change them at some point. I take a look at the license.
