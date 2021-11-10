From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: 3.11.2 -> 3.11.4
Date: Wed, 10 Nov 2021 00:07:20 +0000
Message-ID: <145172.rc746145508@nixpkgs.nixlore.dev>
In-Reply-To: <145172.patch.6ae439ca12b0@nixpkgs.nixlore.dev>
References: <145172@nixpkgs.nixlore.dev> <145172.patch.6ae439ca12b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145172#discussion_r746145508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
> @@ -11,7 +11,7 @@ in stdenv.mkDerivation rec {
>    src = fetchurl {
>      url =
>        "https://download.moodle.org/stable${stableVersion}/${pname}-${version}.tgz";

```suggestion
    url = "https://download.moodle.org/stable${stableVersion}/${pname}-${version}.tgz";
```
