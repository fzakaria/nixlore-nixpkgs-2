From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway: init at 1.8.3
Date: Sat, 23 Jul 2022 21:32:48 +0000
Message-ID: <182603.rc928166958@nixpkgs.nixlore.dev>
In-Reply-To: <182603.patch.60a93661cab3@nixpkgs.nixlore.dev>
References: <182603@nixpkgs.nixlore.dev> <182603.patch.60a93661cab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182603#discussion_r928166958
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/railway/default.nix b/pkgs/development/tools/railway/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description = "Railway CLI";
> +    homepage = "https://railway.app";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Crafter ];
> +  };
> +}
> +
> +

Remove these stray newlines.
