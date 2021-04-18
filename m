From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Sun, 18 Apr 2021 07:24:35 +0000
Message-ID: <119737.rc615355754@nixpkgs.nixlore.dev>
In-Reply-To: <119737.rc615353006@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev> <119737.rc615353006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#discussion_r615355754
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/remake/default.nix b/pkgs/development/tools/build-managers/remake/default.nix
> @@ -1,27 +1,68 @@
> [...]
> +    owner = "rocky";
> +    repo = "remake";
> +    rev = "release_${remakeVersion}%2Bdbg-${dbgVersion}";
> +    sha256 = "0fidz2jpy2c9pn16xv485jv575kikhs0dlcdh1qfl5l8xv1px79a";
> +  };
> +  po_files = fetchftpdir {
> +    url = "http://translationproject.org/latest/make";
> +    sha256 = "0y8sw9isjmbb8466lh14sk70zl49nyql2nf6494ln6083jzsgcil";

https://github.com/rocky/remake/issues/46 mentions to use [released sources](https://github.com/rocky/remake/issues/46#issuecomment-532922782) instead of using github, to avoid requiring internet access during the build (a.k.a. downloading unpinned translation files).

@SCOTT-HAMILTON : Your thoughts?
