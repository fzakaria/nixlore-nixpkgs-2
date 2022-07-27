From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: init at 1.1.2
Date: Wed, 27 Jul 2022 03:41:37 +0000
Message-ID: <182944.rc930589260@nixpkgs.nixlore.dev>
In-Reply-To: <182944.rc929789269@nixpkgs.nixlore.dev>
References: <182944@nixpkgs.nixlore.dev> <182944.rc929789269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182944#discussion_r930589260
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    typing-extensions
> +    setuptools
> +  ];
> +
> +  doCheck = false;

I added `preCheck` to remove the file, thank you for reminding me.
