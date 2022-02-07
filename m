From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Mon, 07 Feb 2022 11:00:34 +0000
Message-ID: <155149.rc800540750@nixpkgs.nixlore.dev>
In-Reply-To: <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r800540750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # Test 01 tries to create a wireguard interface, which requires sudo.
> +  doCheck = true;
> +  checkFlags = "--skip device";
> +
> +  passthru.tests = {
> +  };
> +

```suggestion
```
