From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 14:26:45 +0000
Message-ID: <207420.rc1056828643@nixpkgs.nixlore.dev>
In-Reply-To: <207420.rc1056714977@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.rc1056714977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056828643
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # in preCheck
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pytest_playwright" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Pytest plugin to write end-to-end browser tests with Playwright.";

Also, remove the period in the end of this.
