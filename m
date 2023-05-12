From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:54:37 +0000
Message-ID: <230370.rc1192604718@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192554446@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192554446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192604718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webdriver-manager/default.nix b/pkgs/development/python-modules/webdriver-manager/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    selenium
> +  ];
> +
> +  # Disabling tests since it requires network
> +  doCheck = false;

Just try it out which tests fail. If the majority fails we can keep them disabled.
