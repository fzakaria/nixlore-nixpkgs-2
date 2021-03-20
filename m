From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.graphite-web: update dependencies
Date: Sat, 20 Mar 2021 19:57:05 +0000
Message-ID: <117056.rc598153042@nixpkgs.nixlore.dev>
In-Reply-To: <117056.rc598152564@nixpkgs.nixlore.dev>
References: <117056@nixpkgs.nixlore.dev> <117056.rc598152564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117056#discussion_r598153042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -15,8 +28,19 @@ buildPythonPackage rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    django django_tagging whisper pycairo cairocffi
> -    ldap memcached pytz urllib3 scandir

Yes, they are required according to https://github.com/graphite-project/graphite-web/blob/1.1.7/requirements.txt.
