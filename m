From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 12:53:20 +0000
Message-ID: <124866.rc641935234@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641935234
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> +{ nixpkgs, systems }:
> +rec {

I have been told using `rec` is an anti-pattern (I guess because it can fail in obscure ways) and it's usage is discouraged.

You are a heavy nix contributor and seem to prefer it. Ergo disagree?
