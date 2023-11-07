From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: 0.8.2 -> 0.9.1
Date: Tue, 07 Nov 2023 15:29:29 +0000
Message-ID: <257545.rc1385109299@nixpkgs.nixlore.dev>
In-Reply-To: <257545.rc1382605379@nixpkgs.nixlore.dev>
References: <257545@nixpkgs.nixlore.dev> <257545.rc1382605379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257545#discussion_r1385109299
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
> @@ -1,29 +1,41 @@
> [...]
> +  version = "0.9.1";
>  
>    src = fetchFromGitLab {
>      owner = "Enthymeme";
>      repo = "hackneyed-x11-cursors";
>      rev = version;
> -    sha256 = "sha256-Wtrw/EzxCj4cAyfdBp0OJE4+c6FouW7+b6nFTLxdXNY=";
> +    hash = "sha256-HKX3r5vsrMnzKhV3MkjeRUB93W64orH2BZTtXX6FLTQ=";

thanks. I'm not sure why my machine keeps fetching a different hash...
