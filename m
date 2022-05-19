From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: Add distribution identifier and distribution.ini
Date: Thu, 19 May 2022 10:29:24 +0000
Message-ID: <173205.rc876890290@nixpkgs.nixlore.dev>
In-Reply-To: <173205.patch.318fae87c0b6@nixpkgs.nixlore.dev>
References: <173205@nixpkgs.nixlore.dev> <173205.patch.318fae87c0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173205#discussion_r876890290
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -161,6 +163,20 @@ let
>        ln -s $lib $out/lib/wasm32-wasi
>      done
>    '';
> +

might be worth adding a comment here explaining what this does/why we add this file
