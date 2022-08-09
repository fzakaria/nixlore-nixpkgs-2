From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Tue, 09 Aug 2022 12:13:45 +0000
Message-ID: <173108.rc941262928@nixpkgs.nixlore.dev>
In-Reply-To: <173108.patch.25cb2fd76058@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.patch.25cb2fd76058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r941262928
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
> @@ -0,0 +1,76 @@
> [...]
> +            scale = 2;
> +          };
> +        };
> +      };
> +
> +      systemd.services.phosh = {
> +        environment = {
> +          # Accelerated graphics fail on phoc 0.20 (wlroots 0.15)

Ah, it sounds like you've tested this against https://github.com/NixOS/nixpkgs/pull/183907 (or similar) and found that the test would fail?
