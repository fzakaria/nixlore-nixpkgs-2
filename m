From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Wed, 02 Aug 2023 17:24:04 +0000
Message-ID: <246506.rc1282214588@nixpkgs.nixlore.dev>
In-Reply-To: <246506.rc1280501423@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.rc1280501423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1282214588
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:

@cafkafk Do you use a tool to format the file? When using `nixpkgs-fmt`, I have the original PR formatting and this is the one that I usually recommend. It would be nice if reviewers could be on the same wavelength on this or else contributors might go crazy.
