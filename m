From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js8call: init at 2.2.0
Date: Tue, 21 Jun 2022 13:53:35 +0000
Message-ID: <178374.rc902651425@nixpkgs.nixlore.dev>
In-Reply-To: <178374.patch.5147a3e4c262@nixpkgs.nixlore.dev>
References: <178374@nixpkgs.nixlore.dev> <178374.patch.5147a3e4c262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178374#discussion_r902651425
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = pname;
> +    rev = "24677a00343c2f3cc53f6762466a4b11893094f8";
> +    sha256 = "sha256-4yGxfG1sdOwOOEhoD664TW7rcajUQzRyH/kqTVMpop0=";
> +  };
> +
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +  buildInputs = [
> +    pkg-config

Typically pkg-config goes into nativeBuildInputs since it's executed at build time
