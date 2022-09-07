From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Wed, 07 Sep 2022 18:35:48 +0000
Message-ID: <188345.rc965159280@nixpkgs.nixlore.dev>
In-Reply-To: <188345.rc960137584@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.rc960137584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r965159280
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  checkTarget = lib.concatStringsSep " " [
> +    "tests"
> +    "check"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Multivariate probabilistic modeling and uncertainty treatment library";
> +    license = with licenses; [lgpl3 gpl3];

✅
