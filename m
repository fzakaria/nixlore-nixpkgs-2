From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Sat, 20 Nov 2021 19:34:53 +0000
Message-ID: <146267.rc753706736@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r753706736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33694,4 +33694,6 @@ with pkgs;
>    };
>  
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +
> +  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;

Please sort this entry into a fitting category.
