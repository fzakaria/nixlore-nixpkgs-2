From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bavarder: init at 0.1.0
Date: Fri, 12 Jan 2024 10:14:10 +0000
Message-ID: <228585.rc1450186217@nixpkgs.nixlore.dev>
In-Reply-To: <228585.rc1181911774@nixpkgs.nixlore.dev>
References: <228585@nixpkgs.nixlore.dev> <228585.rc1181911774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228585#discussion_r1450186217
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baichat-py/default.nix b/pkgs/development/python-modules/baichat-py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ];
> +
> +  # No tests implemented.
> +  doCheck = false;
> +}

@0xMRTT can you please check?
