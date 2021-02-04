From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyshark: init at 0.4.2.11
Date: Thu, 04 Feb 2021 19:41:25 +0000
Message-ID: <111729.rc570495640@nixpkgs.nixlore.dev>
In-Reply-To: <111729.rc569319070@nixpkgs.nixlore.dev>
References: <111729@nixpkgs.nixlore.dev> <111729.rc569319070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111729#discussion_r570495640
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    py
> +    lxml
> +  ];
> +
> +  checkInputs = [
> +    pytest

Sure, done
