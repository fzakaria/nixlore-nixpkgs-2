From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker: 3.0.4 -> 3.1.1
Date: Sat, 03 Apr 2021 22:50:25 +0000
Message-ID: <118439.rc606719616@nixpkgs.nixlore.dev>
In-Reply-To: <118439.patch.1c10bb68aa1c@nixpkgs.nixlore.dev>
References: <118439@nixpkgs.nixlore.dev> <118439.patch.1c10bb68aa1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118439#discussion_r606719616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-tap/default.nix b/pkgs/development/python-modules/python-tap/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "python-tap";
> +    repo = "tappy";
> +    rev = "v${version}";
> +    sha256 = "sha256-KKuIIG5IRsVIWxFv+amn/fo7CFMkQW3hbCA0ygJROyc=";
> +  };

Missing pythonImportsCheck.
