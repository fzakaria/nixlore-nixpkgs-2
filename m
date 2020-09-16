From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 16 Sep 2020 10:28:40 +0000
Message-ID: <97469.rc489333295@nixpkgs.nixlore.dev>
In-Reply-To: <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r489333295
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -36,7 +58,8 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "Thermal Daemon";
>      homepage = "https://01.org/linux-thermal-daemon";
> -    license = licenses.gpl2;
> +    changelog = "https://github.com/intel/thermal_daemon/blob/master/README.txt";
> +    license = licenses.gpl2Only;

From the changelog:

```
Version 0.5
- License update to GPL v2 or later
```
