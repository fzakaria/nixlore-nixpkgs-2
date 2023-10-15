From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerc: fix version number and wrap gnupg
Date: Sun, 15 Oct 2023 23:41:15 +0000
Message-ID: <259861.rc1359974087@nixpkgs.nixlore.dev>
In-Reply-To: <259861@nixpkgs.nixlore.dev>
References: <259861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259861#discussion_r1359974087
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/version.patch b/pkgs/applications/networking/mailreaders/aerc/version.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 95556bc..05bb92d 100644
> +--- a/GNUmakefile
> ++++ b/GNUmakefile
> +@@ -1,6 +1,6 @@
> + # variables that can be changed by users
> + #
> +-VERSION ?= $(shell git describe --long --abbrev=12 --tags --dirty 2>/dev/null || echo 0.15.2)
> ++VERSION ?= $(shell git describe --long --abbrev=12 --tags --dirty 2>/dev/null || echo 0.16.0)

What if we set this automatically from the derivation `version`? (For that matter, does it work to set `VERSION` directly in the derivation rather than using a patch?)
