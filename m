From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Wed, 29 Jan 2025 00:40:24 +0000
Message-ID: <244121.rc1933049130@nixpkgs.nixlore.dev>
In-Reply-To: <244121.rc1705799237@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.rc1705799237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1933049130
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ] ++ lib.optionals withVoice [
> +    libopus
> +    pynacl
> +    ffmpeg
> +  ];

Still not sure how to handle this with that required patch. If there is a specific thing I should do, please let me know.
