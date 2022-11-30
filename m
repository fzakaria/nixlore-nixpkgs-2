From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Wed, 30 Nov 2022 16:45:33 +0000
Message-ID: <194169.rc1036210220@nixpkgs.nixlore.dev>
In-Reply-To: <194169.rc1023510425@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.rc1023510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r1036210220
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "-s" "-w" "-X main.version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wireguard overlay mesh network manager";
> +    homepage = "https://github.com/costela/wesher";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ tylerjl ];

@balsoft thanks, it seems like the right approach to me :+1: 

@SuperSandro2000 I bumped the dependencies but ended up chasing more errors - I may head to the upstream repo and ask for a new release to get newer deps/updated changes which may help here.
