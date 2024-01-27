From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Sat, 27 Jan 2024 12:02:09 +0000
Message-ID: <256173.rc1468449945@nixpkgs.nixlore.dev>
In-Reply-To: <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev> <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1468449945
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ianny/package.nix b/pkgs/by-name/ia/ianny/package.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, stdenv

Could you please clean unused arguments ?
