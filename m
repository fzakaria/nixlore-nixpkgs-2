From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sun, 10 Jan 2021 20:23:50 +0000
Message-ID: <106052.rc554617983@nixpkgs.nixlore.dev>
In-Reply-To: <106052.rc554617613@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.rc554617613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r554617983
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook copyDesktopItems ];
> +  propagatedBuildInputs = [ alsaLib libX11 pcsclite ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

But I am approving since for now it is looking right (the desktop file is included).
