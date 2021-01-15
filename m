From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioh2: mark broken
Date: Fri, 15 Jan 2021 06:38:02 +0000
Message-ID: <109409.rc557903285@nixpkgs.nixlore.dev>
In-Reply-To: <109409.rc557878745@nixpkgs.nixlore.dev>
References: <109409@nixpkgs.nixlore.dev> <109409.rc557878745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109409#discussion_r557903285
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioh2/default.nix b/pkgs/development/python-modules/aioh2/default.nix
> @@ -19,5 +19,6 @@ buildPythonPackage rec {
>      description = "HTTP/2 implementation with hyper-h2 on Python 3 asyncio";
>      license = licenses.bsd3;
>      maintainers = [ maintainers.qyliss ];
> +    broken = true;

As reference: https://github.com/decentfox/aioh2/issues/24
