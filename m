From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-packages: add functional-linear-algebra library at v0.1
Date: Wed, 14 Oct 2020 12:35:18 +0000
Message-ID: <100466.rc504639755@nixpkgs.nixlore.dev>
In-Reply-To: <100466@nixpkgs.nixlore.dev>
References: <100466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100466#discussion_r504639755
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/fla/default.nix b/pkgs/development/libraries/agda/fla/default.nix
> @@ -0,0 +1,14 @@
> +fetchFromGitHub:

Can you use a similar format to the other Agda libraries? Starting with `{ pkgs,` usually. You can then `inherit (pkgs) fetchFromGitHub` I believe.
