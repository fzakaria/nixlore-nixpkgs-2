From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 18:17:57 +0000
Message-ID: <94804.rc466600234@nixpkgs.nixlore.dev>
In-Reply-To: <94804@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466600234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

We shouldn't read nixops config options inside nixpkgs IMHO. Can we just ask for a location to certain files containing secrets (with sane defaults), and ask the user however they seem fit?
