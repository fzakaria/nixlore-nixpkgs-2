From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dearpygui: init at 1.1.3
Date: Tue, 18 Jan 2022 12:22:08 +0000
Message-ID: <152335.rc786698149@nixpkgs.nixlore.dev>
In-Reply-To: <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
References: <152335@nixpkgs.nixlore.dev> <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152335#discussion_r786698149
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "imgui";
> +    rev = "1b435ae3e07ca813eb3ef40aaabe7053f5570fae";
> +    sha256 = "sha256-4UqRKgwaERUz2GQdEZbGmWOj8tAaP+thSlaOBRt06Ho=";
> +  };
> +in
> +buildPythonPackage rec {
> +  pname = "DearPyGui";
> +  version = "v1.1.3";

```suggestion
  version = "1.1.3";
```
The version should start with a digit here, no "v" prefix. See [manual#sec-package-naming](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming).
