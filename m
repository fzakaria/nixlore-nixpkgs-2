From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.intake: unstable-2023-08-24 -> 0.7.0
Date: Mon, 18 Sep 2023 12:46:14 +0000
Message-ID: <255872.rc1328670107@nixpkgs.nixlore.dev>
In-Reply-To: <255872.rc1328664248@nixpkgs.nixlore.dev>
References: <255872@nixpkgs.nixlore.dev> <255872.rc1328664248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255872#discussion_r1328670107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
> @@ -26,16 +25,16 @@
> [...]
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "81b1567a2030adfb22b856b4f63cefe35de68983";

My bad, I forgot to push the latest changes.
