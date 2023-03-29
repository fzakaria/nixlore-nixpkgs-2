From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concord: init at 2.2.0
Date: Wed, 29 Mar 2023 14:21:02 +0000
Message-ID: <223718.rc1152024729@nixpkgs.nixlore.dev>
In-Reply-To: <223718.rc1151973908@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev> <223718.rc1151973908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718#discussion_r1152024729
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    home = "https://cogmasters.github.io/concord/";
> +    description = "A Discord API wrapper library made in C ";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mrtuxa ];
> +    platforms = platforms.linux;
> +  };
> +

Not resolved.
