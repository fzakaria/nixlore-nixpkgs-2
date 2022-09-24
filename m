From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 24 Sep 2022 18:21:19 +0000
Message-ID: <192285.rc979285094@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r979285094
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rev = "d7499a1f91fb5e4ec947445c566f8ae41cec6c72";
> +    hash = "sha256-I+d+oTOTNaMPkk9vdFHhm/g8EtPTZnsWv8yPUa0uNHQ=";
> +  };
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/yarn.lock";
> +    hash = "sha256-UkSdVRqFp6bj7zz4ZRMD47tVpuS7x7F1MiEei+87kyg=";
> +  };

I think this isn’t necessary, although removing it may be an import-from-derivation
