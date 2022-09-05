From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 05 Sep 2022 13:16:58 +0000
Message-ID: <189807.rc962899159@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r962899159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "A fancy self-hosted monitoring tool";
> +    homepage = "https://github.com/louislam/uptime-kuma";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ julienmalka ];
> +  };
> +
> +}
> +

```suggestion
  };
}
```
