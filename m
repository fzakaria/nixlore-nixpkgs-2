From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: 2.11.2 -> unstable-2021-10-14
Date: Tue, 26 Oct 2021 21:16:36 +0000
Message-ID: <141569.rc736928357@nixpkgs.nixlore.dev>
In-Reply-To: <141569.patch.b473ba84c400@nixpkgs.nixlore.dev>
References: <141569@nixpkgs.nixlore.dev> <141569.patch.b473ba84c400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141569#discussion_r736928357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -19,30 +20,23 @@
> [...]
> -    # In a future version it will also contain
>      # * CCCoreLib
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    # TODO: Remove with next CloudCompare release (see https://github.com/CloudCompare/CloudCompare/pull/1478)
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
