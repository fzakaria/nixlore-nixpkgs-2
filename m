From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.8 -> 15.2.10 and python dependency fix
Date: Wed, 07 Apr 2021 13:55:06 +0000
Message-ID: <118724.rc608677300@nixpkgs.nixlore.dev>
In-Reply-To: <118724.patch.99852537fba1@nixpkgs.nixlore.dev>
References: <118724@nixpkgs.nixlore.dev> <118724.patch.99852537fba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118724#discussion_r608677300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -134,7 +135,6 @@ in rec {
>  
>      patches = [
>        ./0000-fix-SPDK-build-env.patch
> -      ./ceph-glibc-2-32-sigdescr_np.patch

Is that patch unused? If so it should be deleted.
