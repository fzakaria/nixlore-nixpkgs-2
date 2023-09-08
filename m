From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Fri, 08 Sep 2023 21:42:10 +0000
Message-ID: <253909.rc1320363048@nixpkgs.nixlore.dev>
In-Reply-To: <253909.rc1319205031@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.rc1319205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320363048
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,57 @@
> +{ ant
> +, fetchFromGitHub
> +, jdk11_headless
> +, jdk8_headless
> +, jre_minimal

If you need to force JDK8, then be consistent and force it everywhere.
