From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Thu, 27 Jul 2023 09:42:33 +0000
Message-ID: <245527.rc1276026451@nixpkgs.nixlore.dev>
In-Reply-To: <245527.patch.4b35e53ffda3@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.patch.4b35e53ffda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1276026451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -7,15 +7,22 @@
> [...]
>      owner = "aquynh";
>      repo = "capstone";
>      rev = version;
> -    sha256 = "sha256-XMwQ7UaPC8YYu4yxsE4bbR3leYPfBHu5iixSLz05r3g=";
> +    sha256 = "sha256-KaQaUfsKUXxhx863zcq+y/2zl5sPa8iar9/2tdRiDJg=";
>    };
>  
> +  # Fix improper path joining https://github.com/NixOS/nixpkgs/issues/144170

That's an upstream issue
