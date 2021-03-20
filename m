From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.graphite-web: update dependencies
Date: Sat, 20 Mar 2021 19:51:55 +0000
Message-ID: <117056.rc598152564@nixpkgs.nixlore.dev>
In-Reply-To: <117056.patch.90358b34ad3c@nixpkgs.nixlore.dev>
References: <117056@nixpkgs.nixlore.dev> <117056.patch.90358b34ad3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117056#discussion_r598152564
X-GitHub-Login: SuperSandro2000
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

txamqp, gunicorn, pyparsing, whitenoise and six where addded.
