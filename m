From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: 1.2.0.2 -> 1.3.0.1
Date: Tue, 14 Sep 2021 12:47:08 +0000
Message-ID: <137816.rc708232005@nixpkgs.nixlore.dev>
In-Reply-To: <137816.patch.827b7b962ce3@nixpkgs.nixlore.dev>
References: <137816@nixpkgs.nixlore.dev> <137816.patch.827b7b962ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137816#discussion_r708232005
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
> @@ -1,29 +1,37 @@
> -{ config, lib, stdenv, autoreconfHook, fetchFromGitHub, pkg-config
> -, alsa-lib, libtool, icu
> +{ config, lib, stdenv, autoreconfHook, fetchFromGitHub, pkg-config, makeWrapper
> +, alsa-lib, alsaPlugins, libtool, icu, pcre2

```suggestion
, alsa-lib, alsa-plugins, libtool, icu, pcre2
```
