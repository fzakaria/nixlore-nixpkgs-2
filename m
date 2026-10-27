From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.8.0
Date: Tue, 27 Oct 2026 14:06:59 +0000
Message-ID: <575637.rc4389657131@nixpkgs.nixlore.dev>
In-Reply-To: <575637.rc4388759540@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.rc4388759540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4389657131
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027140659.BdKGhtcQrElCiDfBbysZm0wIlF-GnwtO_16wwqPsEXk@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> +{
> +  stdenv,
> +  fetchFromCodeberg,
> +  lib,

Why this order?
