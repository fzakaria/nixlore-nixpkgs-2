From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Tue, 07 Feb 2023 20:05:24 +0000
Message-ID: <209733.rc1099151731@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1098995187@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1098995187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1099151731
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  wrapQtAppsHook,
> +  libusb1,
> +  libyamlcpp,
> +  qtlocation,
> +  qtserialport,
> +  qttools,
> +  qtbase,
> +}:

@SuperSandro2000 This has not been decided yet, but the actively-discussed [RFC 101](https://github.com/NixOS/rfcs/pull/101) is about this. Contrary to what you're saying though, the shepherd team (which I'm part of) is tending towards alejandra, not away from it. So until the RFC is over, please don't tell people what formatter they should use.
