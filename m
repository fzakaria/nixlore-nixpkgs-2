From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpsd:_3.21_=E2=86=92_3.22?=
Date: Fri, 26 Feb 2021 07:38:40 +0000
Message-ID: <114394.rc583438771@nixpkgs.nixlore.dev>
In-Reply-To: <114394.patch.58de60f30bc9@nixpkgs.nixlore.dev>
References: <114394@nixpkgs.nixlore.dev> <114394.patch.58de60f30bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114394#discussion_r583438771
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -104,7 +101,8 @@ stdenv.mkDerivation rec {
>        diagnostic monitoring and profiling of receivers and feeding
>        location-aware applications GPS/AIS logs for diagnostic purposes.
>      '';
> -    homepage = "http://catb.org/gpsd/";
> +    homepage = "https://gpsd.gitlab.io/gpsd/index.html";
> +    changelog = "https://gitlab.com/gpsd/gpsd/-/blob/release-${version}/NEWS";

I've never seen meta.changelog before. Is there some tooling that uses it?
