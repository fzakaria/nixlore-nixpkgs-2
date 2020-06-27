From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: 0.221 -> 0.222
Date: Sat, 27 Jun 2020 06:26:52 +0000
Message-ID: <91618.rc446492002@nixpkgs.nixlore.dev>
In-Reply-To: <91618.patch.bb0ec286725f@nixpkgs.nixlore.dev>
References: <91618@nixpkgs.nixlore.dev> <91618.patch.bb0ec286725f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91618#discussion_r446492002
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -26,7 +26,7 @@ in mkDerivation {
>      owner = "mamedev";
>      repo = "mame";
>      rev = "mame${majorVersion}${minorVersion}";
> -    sha256 = "1pqwa5qcrk0wgbyns6fkv7j3pn7byf216cixc3phhhgvfidgr8ww";
> +    sha256 = "1jwc50hmlrkdj204gqcvf7lvgb1r6rhj8hhckykylb1mli04c7gy";

Both ofborg and my local machine get a different hash, namely:

```suggestion
    sha256 = "1ij08h7cflr76qzyhhj21948275lqkpzi9r4pbc7h2avrlpsijx4";
```
