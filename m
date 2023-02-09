From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scholarly: init at 1.7.11
Date: Thu, 09 Feb 2023 18:00:57 +0000
Message-ID: <213052.rc1101841488@nixpkgs.nixlore.dev>
In-Reply-To: <213052.patch.5756626e165a@nixpkgs.nixlore.dev>
References: <213052@nixpkgs.nixlore.dev> <213052.patch.5756626e165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213052#discussion_r1101841488
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scholarly/default.nix b/pkgs/development/python-modules/scholarly/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    httpx
> +    python-dotenv
> +    selenium
> +    sphinx-rtd-theme
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

Can we really not enable any tests? Python packages having tests enabled are a lot easier to keep properly working according to the python maintainers. Otherwise people may be flying blind a bit more.
