From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qMasterPassword: 1.2.2 -> git master
Date: Sun, 30 Jan 2022 03:02:03 +0000
Message-ID: <157282.rc795118874@nixpkgs.nixlore.dev>
In-Reply-To: <157282.patch.e1aa7d7609f7@nixpkgs.nixlore.dev>
References: <157282@nixpkgs.nixlore.dev> <157282.patch.e1aa7d7609f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157282#discussion_r795118874
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "bkueng";
> -    repo = name;
> -    rev = "v${version}";
> -    sha256 = "0l0jarvfdc69rcjl2wa0ixq8gp3fmjsy9n84m38sxf3n9j2bh13c";
> +    repo = "qMasterPassword";
> +    rev = "master";

I missed this on the first pass, but needs to be pinned to a specific commit hash, or the build will break when upstream changes.
