From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: use nix (2.4) and remove enableFlakes
Date: Tue, 09 Nov 2021 19:43:12 +0000
Message-ID: <145236.rc745955865@nixpkgs.nixlore.dev>
In-Reply-To: <145236.patch.c03040cfd5fe@nixpkgs.nixlore.dev>
References: <145236@nixpkgs.nixlore.dev> <145236.patch.c03040cfd5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145236#discussion_r745955865
X-GitHub-Login: Mic92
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

This flag should be kept until the enableFlakes option in  home-manager module is removed for backwards compatibility: https://github.com/nix-community/home-manager/commit/e0f2949c981a636ff1a75bd075e2a614af3bafb1#diff-eb8eb2f4b79093c79e0d41d3d83055d80638db98059567e66005a144c8c9df8dR79
