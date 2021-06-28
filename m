From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lmnotify: init at 0.0.4
Date: Mon, 28 Jun 2021 09:02:16 +0000
Message-ID: <128468.rc659608034@nixpkgs.nixlore.dev>
In-Reply-To: <128468.patch.86f22c6b2b04@nixpkgs.nixlore.dev>
References: <128468@nixpkgs.nixlore.dev> <128468.patch.86f22c6b2b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128468#discussion_r659608034
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lmnotify/default.nix b/pkgs/development/python-modules/lmnotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ oauthlib requests requests_oauthlib ];
> +
> +  doCheck = false; # no tests exist
> +
> +  pythonImportsCheck = [ "lmnotify" ];
> +
> +  meta = with lib; {
> +    description = "lmnotify is a package for sending notifications to LaMetric Time.";

Descriptions shouldn't start with the package name or end with a period: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
Please fix that in a follow-up PR.
