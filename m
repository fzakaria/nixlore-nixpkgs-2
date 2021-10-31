From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sun, 31 Oct 2021 21:45:59 +0000
Message-ID: <142562.rc739880434@nixpkgs.nixlore.dev>
In-Reply-To: <142562.rc736224209@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.rc736224209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r739880434
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1785,6 +1785,8 @@ with pkgs;
>  
>    pacparser = callPackage ../tools/networking/pacparser { };
>  
> +  parquet-tools = with python3Packages; toPythonApplication parquet-tools;

Actually, I just saw it claims to be compatible. So we probably do want to ship it instead of parquet-tools.
