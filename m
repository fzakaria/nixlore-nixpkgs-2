From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Fri, 21 Apr 2023 00:39:15 +0000
Message-ID: <226992.rc1173201968@nixpkgs.nixlore.dev>
In-Reply-To: <226992.rc1173179739@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev> <226992.rc1173179739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173201968
X-GitHub-Login: kira-bruneau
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

Ok - I'd be happy to maintain it then!
