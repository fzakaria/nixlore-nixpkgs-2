From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wad: init at 0.4.6
Date: Thu, 31 Dec 2020 16:46:02 +0000
Message-ID: <107876.rc550547882@nixpkgs.nixlore.dev>
In-Reply-To: <107876.rc549870736@nixpkgs.nixlore.dev>
References: <107876@nixpkgs.nixlore.dev> <107876.rc549870736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107876#discussion_r550547882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wad/default.nix b/pkgs/tools/security/wad/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    mock
> +  ];
> +
> +  pythonImportsCheck = [
> +    "wad"
> +  ];

Changed
