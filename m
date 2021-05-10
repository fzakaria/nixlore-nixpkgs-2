From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pytomlpp: init at 0.3.5
Date: Mon, 10 May 2021 06:47:10 +0000
Message-ID: <122402.rc629086556@nixpkgs.nixlore.dev>
In-Reply-To: <122402.rc629085463@nixpkgs.nixlore.dev>
References: <122402@nixpkgs.nixlore.dev> <122402.rc629085463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122402#discussion_r629086556
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pythonImportsCheck = [ "pytomlpp" ];
> +
> +  meta = with lib; {
> +    description = "A python wrapper for tomlplusplus";
> +    homepage    = "https://github.com/bobfang1992/pytomlpp";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ evils ];

this style was copied from another file i used as a template, will remove it
