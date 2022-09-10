From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.38.4 -> 1.40.0
Date: Sat, 10 Sep 2022 23:10:43 +0000
Message-ID: <187181.rc967713214@nixpkgs.nixlore.dev>
In-Reply-To: <187181.rc967656329@nixpkgs.nixlore.dev>
References: <187181@nixpkgs.nixlore.dev> <187181.rc967656329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187181#discussion_r967713214
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/fix-paths.patch b/pkgs/tools/networking/networkmanager/fix-paths.patch
> @@ -78,22 +78,12 @@ index bebc53a851..93710455d5 100644
> [...]
> +index 7ad5bee509..f82063afa8 100644
>  --- a/src/libnmc-base/nm-vpn-helpers.c
>  +++ b/src/libnmc-base/nm-vpn-helpers.c
> -@@ -198,25 +198,8 @@ nm_vpn_openconnect_authenticate_helper(const char *host,
> -     gs_free const char **output_v = NULL;
> -     const char *const   *iter;
> -     const char          *path;
> --    const char *const    DEFAULT_PATHS[] = {

Thank you, good catch. This was an accident while I was cleaning up the patches, not an intentional change :-)
