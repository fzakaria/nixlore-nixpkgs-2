From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 20:03:57 +0000
Message-ID: <212328.rc1085863244@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085849954@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085849954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085863244
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,283 @@
> [...]
> +          homepage = "https://github.com/flutter/engine";
> +          license = licenses.bsd3;
> +          maintainers = with maintainers; [ RossComputerGuy ];
> +
> +          # This build takes a long time; particularly on slow architectures
> +          # TODO update times
> +          # 1 hour on 32x3.6GHz -> maybe 12 hours on 4x2.4GHz
> +          timeout = 24 * 3600;

Done
