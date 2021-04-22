From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pg8000: 1.19.0 -> 1.19.2
Date: Thu, 22 Apr 2021 10:01:15 +0000
Message-ID: <120152.rc618261148@nixpkgs.nixlore.dev>
In-Reply-To: <120152.rc618218071@nixpkgs.nixlore.dev>
References: <120152@nixpkgs.nixlore.dev> <120152.rc618218071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120152#discussion_r618261148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pg8000/default.nix b/pkgs/development/python-modules/pg8000/default.nix
> @@ -8,12 +8,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-EexwwLIOpECAfiyGmUDxSE7qk9cbQ1gHtjhW3YK3RN0=";
> +    sha256 = "sha256-RMu008kS8toWfKAr+YoAQPfpMmDk7xFMKNXWFSAS6gc=";
>    };
>  
>    propagatedBuildInputs = [passlib scramp ];

Hmm, I thought that I fixed the `substituteInPlace` in 4327dfa. Apparently not, thanks for checking.
