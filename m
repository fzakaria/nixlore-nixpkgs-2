From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 18:39:10 +0000
Message-ID: <213256.rc1092338258@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091827894@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091827894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1092338258
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> [...]
> +Causes the boot loader to be (re)installed on the device specified by the
> +relevant configuration options.
> +.
> +.It Fl -no-build-nix
> +Normally,
> +.Nm
> +first builds the
> +.Ql nixUnstable

it doesn't seem to be, but what actually happens is a bit to convoluted for us to pick apart and fix this particular inaccuracy. not sure what else to put here that wouldn't also be wrong (since there's a least one fixed path and one eval-config-dependent path involved)
