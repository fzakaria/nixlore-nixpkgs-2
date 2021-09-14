From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:39:00 +0000
Message-ID: <137838.rc708732676@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.7e1f162c6ae3@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.7e1f162c6ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708732676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ironicclient/default.nix b/pkgs/development/python-modules/python-ironicclient/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  checkInputs = [
> +    stestr
> +    requests-mock
> +    oslotest
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck

We don't need to add the preHooks because we can't use any of the default phases/hooks anyway.
