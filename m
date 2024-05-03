From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dearpygui: init at 1.1.3
Date: Fri, 03 May 2024 07:33:02 +0000
Message-ID: <152335.rc1588840093@nixpkgs.nixlore.dev>
In-Reply-To: <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
References: <152335@nixpkgs.nixlore.dev> <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152335#discussion_r1588840093
X-GitHub-Login: getchoo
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
