From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Fri, 21 Apr 2023 00:33:28 +0000
Message-ID: <226992.rc1173199819@nixpkgs.nixlore.dev>
In-Reply-To: <226992.rc1173179739@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev> <226992.rc1173179739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173199819
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ukmm/default.nix b/pkgs/applications/emulators/ukmm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A new mod manager for The Legend of Zelda: Breath of the Wild. Successor to BCML.";
> +    homepage = "https://github.com/NiceneNerd/ukmm";
> +    changelog = "https://github.com/NiceneNerd/ukmm/releases/tag/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [];

I haven't played any Zelda in my life so I don't think I want to pay attention to this. Also, I don't know nix language. Just borrowing codes from others and piercing puzzles together enough to get this working.
