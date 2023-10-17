From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: 0.4.1 -> 0.4.2
Date: Tue, 17 Oct 2023 10:14:24 +0000
Message-ID: <259688.rc1361870655@nixpkgs.nixlore.dev>
In-Reply-To: <259688.rc1361858617@nixpkgs.nixlore.dev>
References: <259688@nixpkgs.nixlore.dev> <259688.rc1361858617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259688#discussion_r1361870655
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -60,12 +41,12 @@ let
>  
>    maubot = python.pkgs.buildPythonPackage rec {
>      pname = "maubot";
> -    version = "0.4.1";
> -    disabled = python.pythonOlder "3.8";
> +    version = "0.4.2";
> +    disabled = python.pythonOlder "3.9";

https://github.com/maubot/maubot/blob/v0.4.2/setup.py#L44
