From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] dnsrecon: 1.1.4 -> 1.1.5
Date: Thu, 27 Jul 2023 09:31:29 +0000
Message-ID: <245348.rc1276014023@nixpkgs.nixlore.dev>
In-Reply-To: <245348.rc1274736336@nixpkgs.nixlore.dev>
References: <245348@nixpkgs.nixlore.dev> <245348.rc1274736336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245348#discussion_r1276014023
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dnsrecon/default.nix b/pkgs/tools/security/dnsrecon/default.nix
> @@ -41,3 +47,4 @@ python3.pkgs.buildPythonApplication rec {
>      maintainers = with maintainers; [ c0bw3b fab ];
>    };
>  }
> +

can you remove it again? It should be good to go after that.
