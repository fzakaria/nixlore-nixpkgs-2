From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/eg25-manager: init at 0.3.0
Date: Mon, 05 Jul 2021 16:27:03 +0000
Message-ID: <129229.rc664040609@nixpkgs.nixlore.dev>
In-Reply-To: <129229.patch.91be46f48fdc@nixpkgs.nixlore.dev>
References: <129229@nixpkgs.nixlore.dev> <129229.patch.91be46f48fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129229#discussion_r664040609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eg25-manager/default.nix b/pkgs/applications/networking/eg25-manager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    glibmm
> +    libgpiod
> +    libgudev
> +    libusb

```suggestion
    libusb1
```
