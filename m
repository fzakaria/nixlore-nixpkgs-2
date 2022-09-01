From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mov-cli: init at unstable-2022-06-30
Date: Thu, 01 Sep 2022 22:13:53 +0000
Message-ID: <189195.rc961144050@nixpkgs.nixlore.dev>
In-Reply-To: <189195.patch.3ba8ce573af2@nixpkgs.nixlore.dev>
References: <189195@nixpkgs.nixlore.dev> <189195.patch.3ba8ce573af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189195#discussion_r961144050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mov-cli";
> +    repo = "mov-cli";
> +    rev = "b89e807e8ffc830b0b18c8e98712441c03774b8e";
> +    sha256 = "sha256-D+OeXcLdkbG4ASbPQYIWf7J1CRZ9jH3UXxfTL4WleY0=";
> +  };
> +
> +  propagatedBuildInputs = with python310.pkgs; [ setuptools httpx click beautifulsoup4 colorama ];

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ setuptools httpx click beautifulsoup4 colorama ];
```
