From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: use nix (2.4) and remove enableFlakes
Date: Tue, 09 Nov 2021 19:56:44 +0000
Message-ID: <145236.rc745965187@nixpkgs.nixlore.dev>
In-Reply-To: <145236.rc745955865@nixpkgs.nixlore.dev>
References: <145236@nixpkgs.nixlore.dev> <145236.rc745955865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145236#discussion_r745965187
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -2,14 +2,8 @@
>  , stdenv
>  , fetchFromGitHub
>  , gnugrep
> -, nixStable
> -, nixUnstable
> -, enableFlakes ? false

https://github.com/nix-community/home-manager/pull/2458
