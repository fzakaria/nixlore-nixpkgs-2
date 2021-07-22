From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devtools: init at 0.6.1
Date: Thu, 22 Jul 2021 11:27:25 +0000
Message-ID: <129898.rc674711700@nixpkgs.nixlore.dev>
In-Reply-To: <129898.rc669208594@nixpkgs.nixlore.dev>
References: <129898@nixpkgs.nixlore.dev> <129898.rc669208594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129898#discussion_r674711700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytestCheckHook pytest-mock ];
> +
> +  meta = with lib; {
> +    description =
> +      "Python's missing debug print command and other development tools";

> Is there a specific width setting that I should use in the future?

We don't really have one. Just keep it reasonable.
