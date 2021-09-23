From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 19:20:10 +0000
Message-ID: <139212.rc715085605@nixpkgs.nixlore.dev>
In-Reply-To: <139212.patch.7dad6965ddc9@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev> <139212.patch.7dad6965ddc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#discussion_r715085605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gigalixir/default.nix b/pkgs/development/python-modules/gigalixir/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qrcode
> +    pyopenssl
> +  ];
> +
> +  checkInputs = [
> +    httpretty
> +    sure
> +    pytest-runner

```suggestion
```
pytest-runner does not work and we patch it out.
