From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Sat, 08 Apr 2023 19:38:22 +0000
Message-ID: <214085.rc1161149841@nixpkgs.nixlore.dev>
In-Reply-To: <214085.patch.cc19650a9f5b@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev> <214085.patch.cc19650a9f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#discussion_r1161149841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activitywatch/default.nix b/pkgs/applications/misc/activitywatch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/{128x128,512x512}/apps
> +    ln -s $installed/media/logo/logo.png $out/share/icons/hicolor/512x512/apps/activitywatch.png
> +    ln -s $installed/media/logo/logo-128.png $out/share/icons/hicolor/128x128/apps/activitywatch.png
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "ActivityWatch is an app that automatically tracks how you spend time on your devices.";

```suggestion
    description = "ActivityWatch is an app that automatically tracks how you spend time on your devices.";
```
