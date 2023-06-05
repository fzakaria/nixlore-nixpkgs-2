From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Mon, 05 Jun 2023 12:48:59 +0000
Message-ID: <234582.rc1218027950@nixpkgs.nixlore.dev>
In-Reply-To: <234582.rc1209430062@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.rc1209430062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1218027950
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportChecks = [ "ndn" ];
> +
> +  meta = with lib; {
> +    description = "An NDN client library with AsyncIO support";
> +    homepage = "https://github.com/named-data/python-ndn";
> +    changelog = "https://github.com/named-data/python-ndn/blob/${rev}/CHANGELOG.rst;

fixed
