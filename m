From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 01 May 2021 16:54:49 +0000
Message-ID: <120453.rc624535669@nixpkgs.nixlore.dev>
In-Reply-To: <120453.patch.ae6f8f926e15@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.patch.ae6f8f926e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r624535669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
> @@ -0,0 +1,90 @@
> +{ lib
> +, fetchurl
> +, python3Packages
> +, python3

please use one or the other, but not both. Looks like python3 isn't actually used
