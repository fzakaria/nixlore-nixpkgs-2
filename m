From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: prune old versions; restructure
Date: Mon, 25 Apr 2022 23:21:16 +0000
Message-ID: <166447.rc858097505@nixpkgs.nixlore.dev>
In-Reply-To: <166447.patch.0f946e28754e@nixpkgs.nixlore.dev>
References: <166447@nixpkgs.nixlore.dev> <166447.patch.0f946e28754e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166447#discussion_r858097505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -77,10 +72,6 @@ buildPythonPackage rec {
> [...]
>    doCheck = false;
>  
> -  passthru = {
> -    collections = ansible-collections;
> -  };
> -
>    meta = with lib; {
>      description = "Radically simple IT automation";

If that would only be true for packaging it. 😂
