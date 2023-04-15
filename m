From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 15:53:05 +0000
Message-ID: <226300.rc1167572180@nixpkgs.nixlore.dev>
In-Reply-To: <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1167572180
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -27,24 +29,30 @@ let
>    version = {
>      "3.7" = "0.1.5";
>      "3.8" = "0.2.3";

```suggestion
    "3.8" = "0.2.4";
```
The new version is [compatible with gnuradio 3.8](https://gitea.osmocom.org/sdr/gr-osmosdr/src/commit/82d6b6db78c829ddf7511826bd2b64be2bc189d5/CMakeLists.txt#L23) too.
