From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Fri, 03 Mar 2023 16:42:52 +0000
Message-ID: <218171.rc1124723950@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1124686628@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1124686628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1124723950
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -15,6 +15,7 @@
>  , pam
>  , pamSupport ? true
>  , sqliteSupport ? true
> +, withPreCompress ? false, brotli

Fixed!
