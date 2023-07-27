From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dark-mode-notify: init at 2022-07-18
Date: Thu, 27 Jul 2023 05:20:18 +0000
Message-ID: <243280.rc1275743818@nixpkgs.nixlore.dev>
In-Reply-To: <243280.rc1275546867@nixpkgs.nixlore.dev>
References: <243280@nixpkgs.nixlore.dev> <243280.rc1275546867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243280#discussion_r1275743818
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dark-mode-notify/default.nix b/pkgs/os-specific/darwin/dark-mode-notify/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, swift
> +, swiftpm
> +, darwin
> +}:
> +
> +stdenv.mkDerivation (final: {
> +  pname = "dark-mode-notify";
> +  version = "2022-07-18";

Applied.
