From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abracadabra: init at 2.1.1
Date: Sun, 28 May 2023 19:13:23 +0000
Message-ID: <234312.rc1208629640@nixpkgs.nixlore.dev>
In-Reply-To: <234312.rc1208611892@nixpkgs.nixlore.dev>
References: <234312@nixpkgs.nixlore.dev> <234312.rc1208611892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234312#discussion_r1208629640
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/abracadabra/default.nix b/pkgs/applications/radio/abracadabra/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qtbase
> +    qtmultimedia
> +    qttools

Yes, works.
