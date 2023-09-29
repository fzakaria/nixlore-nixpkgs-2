From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: support for Kerberos authentication
Date: Fri, 29 Sep 2023 13:05:08 +0000
Message-ID: <257989.rc1341340294@nixpkgs.nixlore.dev>
In-Reply-To: <257989.rc1341038337@nixpkgs.nixlore.dev>
References: <257989@nixpkgs.nixlore.dev> <257989.rc1341038337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257989#discussion_r1341340294
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -16,6 +16,7 @@
>  , enableWidevine ? false, widevine-cdm ? null
>  , commandLineArgs ? ""
>  , pulseSupport ? stdenv.isLinux, libpulseaudio
> +, libkrb5

Thanks, done.
