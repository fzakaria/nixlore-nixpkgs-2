From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nesthub: init at 1.2.0
Date: Mon, 20 Sep 2021 04:06:23 +0000
Message-ID: <138592.rc711865513@nixpkgs.nixlore.dev>
In-Reply-To: <138592.patch.1ddce35e1adb@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev> <138592.patch.1ddce35e1adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592#discussion_r711865513
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/nesthub/default.nix b/pkgs/servers/misc/nesthub/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  meta = with lib; {
> +    description = "HomeKit bridge for Nest thermostats";
> +    homepage = "https://github.com/yangl1996/nesthub";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nateinaction ];
> +  };
> +}
> +

```suggestion
```
