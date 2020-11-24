From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Tue, 24 Nov 2020 11:38:42 +0000
Message-ID: <101063.rc529480151@nixpkgs.nixlore.dev>
In-Reply-To: <101063.rc529093776@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev> <101063.rc529093776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#discussion_r529480151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysychonaut/default.nix b/pkgs/development/python-modules/pysychonaut/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ requests requests-cache beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pysychonaut" ];
> +
> +  meta = with lib; {
> +    description = "Unofficial python api for Erowid, PsychonautWiki and AskTheCaterpillar";
> +    homepage = "https://github.com/OpenJarbas/PySychonaut";
> +    maintainers = [ maintainers.ivar ];

It makes changing maintainers very easy and repeating the same word 3 times looks worse.
