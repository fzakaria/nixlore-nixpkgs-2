From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Thu, 18 Jan 2024 18:10:05 +0000
Message-ID: <255185.rc1457816581@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1457502574@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1457502574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1457816581
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/nrfconnect/default.nix b/pkgs/tools/bluetooth/nrfconnect/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, fetchurl
> +, appimageTools
> +}:

ah, sorry, the reason was my way of using it. If segger-jlink is in pkgs, everything is fine.
