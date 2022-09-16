From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-espmonitor: init at 0.10.0
Date: Fri, 16 Sep 2022 20:10:34 +0000
Message-ID: <191487.rc973356518@nixpkgs.nixlore.dev>
In-Reply-To: <191487.patch.e468c7f795d3@nixpkgs.nixlore.dev>
References: <191487@nixpkgs.nixlore.dev> <191487.patch.e468c7f795d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191487#discussion_r973356518
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-espmonitor/default.nix b/pkgs/development/tools/rust/cargo-espmonitor/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoSha256 = "d0tN6NZiAd+RkRy941fIaVEw/moz6tkpL0rN8TZew3g=";
> +
> +  meta = with lib; {
> +    description = "Cargo tool for monitoring ESP32/ESP8266 execution";
> +    homepage = "https://github.com/esp-rs/espmonitor";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
