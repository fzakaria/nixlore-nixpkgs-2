From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 12:52:51 +0000
Message-ID: <137838.rc709155183@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.c3c981d590f2@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.c3c981d590f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709155183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  checkInputs = [
> +    stestr
> +    testscenarios
> +    requests-mock
> +  ];
> +
> +  checkPhase = ''
> +    stestr run -e <(echo "\

```suggestion
    stestr run -e <(echo "
```
