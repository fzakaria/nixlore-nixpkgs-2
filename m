From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: pass through platformio
Date: Tue, 14 Jul 2026 14:52:27 +0000
Message-ID: <205250.rc3580065664@nixpkgs.nixlore.dev>
In-Reply-To: <205250.patch.4816483d8b31@nixpkgs.nixlore.dev>
References: <205250@nixpkgs.nixlore.dev> <205250.patch.4816483d8b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205250#discussion_r3580065664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -52,6 +52,7 @@ with python.pkgs; buildPythonApplication rec {
>      kconfiglib
>      paho-mqtt
>      pillow
> +    platformio

So why is `ESPHOME_USE_SUBPROCESS` still there? This is a terrible idea.
