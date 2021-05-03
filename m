From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 04:43:52 +0000
Message-ID: <121542.rc624871663@nixpkgs.nixlore.dev>
In-Reply-To: <121542.patch.b2617ab4b65a@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev> <121542.patch.b2617ab4b65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#discussion_r624871663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    owner = "GNOME";
> +    repo = "libadwaita";
> +    rev = "8d66b987a19979d9d7b85dacc6bad5ce0c8743fe";
> +    sha256 = "0i3wav6jsyi4w4i2r1rad769m5y5s9djj4zqb7dfyh0bad24ba3q";
> +  };
> +
> +  nativeBuildInputs = [
> +    docbook_xsl

```suggestion
    docbook-xsl-nons
```
