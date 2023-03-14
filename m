From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:17:47 +0000
Message-ID: <221109.rc1135313751@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.6549d8213f68@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.6549d8213f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1135313751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -1,6 +1,8 @@
>  let
> -  # The warning is in a top-level let binding so it is only printed once.
> +  # The warnings are in a top-level let binding so it is only printed once.
>    minimalModulesWarning = warn "lib.nixos.evalModules is experimental and subject to change. See nixos/lib/default.nix" null;
> +  standardModulesWarning = warn "lib.nixos.evalSystem is experimental and subject to change. See nixos/lib/default.nix" null;

Unlike minimal, this one should be possible to stabilize soon-ish.
