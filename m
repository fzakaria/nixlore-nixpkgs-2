From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcui: init at 0.1.1
Date: Sat, 27 Jun 2020 23:38:39 +0000
Message-ID: <91627.rc446579235@nixpkgs.nixlore.dev>
In-Reply-To: <91627.rc446345438@nixpkgs.nixlore.dev>
References: <91627@nixpkgs.nixlore.dev> <91627.rc446345438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91627#discussion_r446579235
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddcui/default.nix b/pkgs/applications/misc/ddcui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    # Using cmake instead of the also-supported qmake because ddcui's qmake
> +    # file is not currently written to support PREFIX installations.
> +    cmake
> +    pkg-config
> +    wrapQtAppsHook

OK, then I'll stick with including it for now to be as close to the manual as possible.
