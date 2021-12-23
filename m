From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Thu, 23 Dec 2021 08:41:18 +0000
Message-ID: <146994.rc774408643@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc774390058@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc774390058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r774408643
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "yamlfix";
> +  version = "0.7.2";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1fdea35a6865c3332a227e0b75ed4c31d0d1a442c0f770353bd23406511fece9";
> +  };

(amend to https://github.com/NixOS/nixpkgs/pull/146994/commits/d83369676cfa770a31d4c4930cee9c2604dcee8d)
