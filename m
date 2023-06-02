From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Fri, 02 Jun 2023 06:26:45 +0000
Message-ID: <234428.rc1213973991@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1213959242@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1213959242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1213973991
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, curl
> +, fetchFromGitHub
> +, jq
> +, makeBinaryWrapper
> +, please-cli

It's necessary for `testers.testVersion`
