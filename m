From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apycula: init at 0.0.1a9
Date: Sun, 19 Sep 2021 07:40:13 +0000
Message-ID: <138450.rc711700414@nixpkgs.nixlore.dev>
In-Reply-To: <138450.patch.059a86bbceda@nixpkgs.nixlore.dev>
References: <138450@nixpkgs.nixlore.dev> <138450.patch.059a86bbceda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138450#discussion_r711700414
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pandas
> +, pillow
> +, crcmod
> +, openpyxl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Apycula";

```suggestion
  pname = "apycula";
```

see https://nixos.org/manual/nixpkgs/stable/#contributing
