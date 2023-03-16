From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Thu, 16 Mar 2023 21:14:15 +0000
Message-ID: <220761.rc1139365176@nixpkgs.nixlore.dev>
In-Reply-To: <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1139365176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ExecStart=$out/bin/picosnitch start-no-daemon
> +    PIDFile=/run/picosnitch.pid
> +
> +    [Install]
> +    WantedBy=multi-user.target
> +  '';
> +
> +  postInstall = ''

This should be done in postPatch if possible
