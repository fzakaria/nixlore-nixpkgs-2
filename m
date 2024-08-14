From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Wed, 14 Aug 2024 05:58:58 +0000
Message-ID: <163583.rc1716349183@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc1715229520@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc1715229520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1716349183
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkin/write-in-app-storage.diff b/pkgs/by-name/fu/funkin/write-in-app-storage.diff
> @@ -0,0 +1,70 @@
> [...]
> +   var _hotkeys:Array<FlxKey>;
> +
> +@@ -66,7 +66,7 @@ class ScreenshotPlugin extends FlxBasic
> +     super();
> +
> +     _hotkeys = params.hotkeys;
> +-    _region = params.region ?? null;
> ++    _region = params.region??null;

Was included by error due to the format-on-save feature of my IDE. Fixed.
