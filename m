From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: 2.2.0-rc2 -> 2.2.0
Date: Sun, 01 Jan 2023 12:53:35 +0000
Message-ID: <194280.rc1059748608@nixpkgs.nixlore.dev>
In-Reply-To: <194280.patch.57e6253b8c03@nixpkgs.nixlore.dev>
References: <194280@nixpkgs.nixlore.dev> <194280.patch.57e6253b8c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194280#discussion_r1059748608
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
> @@ -15,23 +15,15 @@
> [...]
>      repo = "LibreCAD";
>      rev = version;
> -    sha256 = "sha256-RNg7ioMriH4A7V65+4mh8NhsUHs/8IbTt38nVkYilCE=";
> +    sha256 = "sha256-1+m+zAwMmStzhVZxrt/WQMJUqGkBUETil/k9rN3bJuI=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

`fetchpatch` can be removed L4.
