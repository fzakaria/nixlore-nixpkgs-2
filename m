From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gp-saml-gui: init at version 0.1
Date: Wed, 12 Apr 2023 13:11:46 +0000
Message-ID: <225888.rc1164116302@nixpkgs.nixlore.dev>
In-Reply-To: <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
References: <225888@nixpkgs.nixlore.dev> <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225888#discussion_r1164116302
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "dlenski";
> +    repo = "gp-saml-gui";
> +    rev = "f1fafba";
> +    sha256 = "sha256-7gIHShtpRhuYeADGz5EdhUcmnI7nUgtaHFYRS4uFvHI=";
> +  };
> +
> +  buildInputs = with pkgs;
> +    pkgs.lib.optional pkgs.stdenv.isLinux glib-networking;

```suggestion
    lib.optional stdenv.isLinux glib-networking;
```
