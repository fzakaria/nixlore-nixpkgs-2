From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.8.0
Date: Tue, 27 Oct 2026 02:39:00 +0000
Message-ID: <575637.rc4384576873@nixpkgs.nixlore.dev>
In-Reply-To: <575637.rc4382907982@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.rc4382907982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4384576873
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027023900.u_xkTzO6RX9Tim8VDdn8MkHAyOs4-ysCRr9SgB5Lwvo@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  stdenv,
> +  fetchFromCodeberg,
> +  lib,
> +
> +  # nativeBuildInputs

i like these comments a lot. I've been doing this ever since @GaetanLepage suggested I add this to one of my prs.
