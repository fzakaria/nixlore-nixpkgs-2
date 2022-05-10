From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Tue, 10 May 2022 15:37:23 +0000
Message-ID: <170641.rc869397009@nixpkgs.nixlore.dev>
In-Reply-To: <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r869397009
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    license = licenses.mit;
> +    homepage = "https://ohmyposh.dev/";
> +    description = "A prompt theme engine for any shell";
> +    maintainers = with maintainers; [ shrykewindgrace ];
> +  };
> +
> +  postInstall =
> +    if getThemes then ''

`lib.optionalString`
