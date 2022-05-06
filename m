From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sov: init at 0.63
Date: Fri, 06 May 2022 23:43:48 +0000
Message-ID: <170459.rc867268136@nixpkgs.nixlore.dev>
In-Reply-To: <170459.patch.491c958faf37@nixpkgs.nixlore.dev>
References: <170459@nixpkgs.nixlore.dev> <170459.patch.491c958faf37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170459#discussion_r867268136
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = "https://github.com/milgra/sov";
> +    description = "An overlay that shows schemas for all workspaces to make navigation in sway easier.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ twitchyliquid64 ];
> +    platforms = platforms.linux;
> +  };
> +}
> +

Please remove this extra line
