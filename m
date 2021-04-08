From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.8 -> 15.2.10 and python dependency fix
Date: Thu, 08 Apr 2021 07:07:28 +0000
Message-ID: <118724.rc609376981@nixpkgs.nixlore.dev>
In-Reply-To: <118724.rc608677300@nixpkgs.nixlore.dev>
References: <118724@nixpkgs.nixlore.dev> <118724.rc608677300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118724#discussion_r609376981
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -134,7 +135,6 @@ in rec {
>  
>      patches = [
>        ./0000-fix-SPDK-build-env.patch
> -      ./ceph-glibc-2-32-sigdescr_np.patch

Ah yes, brainfart, thanks :)
