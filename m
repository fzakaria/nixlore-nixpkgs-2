From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sat, 13 Jan 2024 20:18:15 +0000
Message-ID: <248972.rc1451598843@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1451598843
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      "tauri-plugin-autostart-0.0.0" = "sha256-FO+ZlRxc9XckNYMMqqQCVWZt9o9k7wPq1FC8ceVw0Vw=";
> +    };
> +  };
> +
> +  buildFeatures = [ "custom-protocol" ];
> +
> +  nativeBuildInputs = [
> +    pkg-config

```suggestion
    makeWrapper
    pkg-config
```
