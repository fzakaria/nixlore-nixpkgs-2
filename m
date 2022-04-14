From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Thu, 14 Apr 2022 20:59:26 +0000
Message-ID: <162931.rc850800275@nixpkgs.nixlore.dev>
In-Reply-To: <162931.patch.009eb36cc8c8@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.patch.009eb36cc8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r850800275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  disabledTests = [
> +    "test_glib_events.TestBaseGLibEventLoop" # Somtimes fail due to imprecise timing
> +  ];
> +
> +  pythonImportsCheck = [ "gbulb" ];
> +
> +  doCheck = true;
> +

```suggestion
```
that is the default
