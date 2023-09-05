From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wikitextparser: init at 0.54.0
Date: Tue, 05 Sep 2023 11:45:16 +0000
Message-ID: <253303.rc1315778293@nixpkgs.nixlore.dev>
In-Reply-To: <253303.rc1315579117@nixpkgs.nixlore.dev>
References: <253303@nixpkgs.nixlore.dev> <253303.rc1315579117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253303#discussion_r1315778293
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wikitextparser/default.nix b/pkgs/development/python-modules/wikitextparser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "wikitextparser" ];
> +
> +  meta = {
> +    homepage = "https://github.com/5j9/wikitextparser";
> +    description = ''

Sounds good.
