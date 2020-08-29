From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noaa-apt: init at 1.2.0
Date: Sat, 29 Aug 2020 06:07:58 +0000
Message-ID: <96519.rc479613615@nixpkgs.nixlore.dev>
In-Reply-To: <96519.patch.a97efc7442bf@nixpkgs.nixlore.dev>
References: <96519@nixpkgs.nixlore.dev> <96519.patch.a97efc7442bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96519#discussion_r479613615
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/noaa-apt/default.nix b/pkgs/applications/radio/noaa-apt/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "NOAA APT image decoder.";
> +    homepage = "http://noaa-apt.mbernardi.com.ar/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ trepetti ];
> +    platforms = platforms.linux ++ platforms.darwin;

Seems like this would work then for `platforms.all`, if so, you could simply remove this line.

```suggestion
```
