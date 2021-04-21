From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Wed, 21 Apr 2021 05:18:59 +0000
Message-ID: <119819.rc617206822@nixpkgs.nixlore.dev>
In-Reply-To: <119819.rc617174887@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.rc617174887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r617206822
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
> @@ -16,6 +16,7 @@ buildPythonPackage rec {
>    ];
>  
>    checkInputs = [
> +    hypothesis
>      pytest

I don't have much will to fix it right now :(
