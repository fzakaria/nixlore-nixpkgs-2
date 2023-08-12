From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-system-monitor-qt: init at 1.5
Date: Sat, 12 Aug 2023 15:55:02 +0000
Message-ID: <202844.rc1292355340@nixpkgs.nixlore.dev>
In-Reply-To: <202844.rc1166093796@nixpkgs.nixlore.dev>
References: <202844@nixpkgs.nixlore.dev> <202844.rc1166093796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202844#discussion_r1292355340
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvidia-system-monitor-qt/default.nix b/pkgs/tools/system/nvidia-system-monitor-qt/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    icon = "qnvsm";
> +    exec = "qnvsm";
> +    categories = [
> +      "System"
> +      "Utility"
> +      "Qt"
> +    ];
> +  };

We don't have a clear guideline on that. That preference is up to the package author.
