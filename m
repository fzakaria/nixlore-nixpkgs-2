From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Mon, 08 Nov 2021 20:53:13 +0000
Message-ID: <145101.rc745084373@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.2c3c7cc34776@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.2c3c7cc34776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745084373
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/garmin-plugin/default.nix b/pkgs/applications/misc/garmin-plugin/default.nix
> @@ -1,28 +1,37 @@
> [...]
> -    homepage = "http://www.andreas-diesner.de/garminplugin";
> -    license = lib.licenses.gpl3;
> -    maintainers = [ ];
> -    platforms = lib.platforms.linux;
> +
> +  meta = with lib; {
> +    homepage = "https://adiesner.github.io/GarminPlugin/";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
