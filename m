From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Mon, 25 Apr 2022 15:26:06 +0000
Message-ID: <160181.rc857755144@nixpkgs.nixlore.dev>
In-Reply-To: <160181.rc857568441@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev> <160181.rc857568441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#discussion_r857755144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://soundux.rocks/";
> +    description = "cross-platform soundboard";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ dandellion ];

Listing other people without their approval is not allowed. Please change that.
