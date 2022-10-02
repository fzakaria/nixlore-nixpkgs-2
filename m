From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sun, 02 Oct 2022 18:00:44 +0000
Message-ID: <182405.rc985274574@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc985242931@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc985242931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r985274574
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libadwaita
> +    sqlite
> +  ];
> +
> +  meta = with lib; {
> +    description = "Track your time without being tracked";
> +    homepage = "https://github.com/lakoliu/Furtherance";
> +    license = licenses.gpl3Only;

Your requests should be present on the latest commit!
