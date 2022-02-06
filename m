From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Sun, 06 Feb 2022 19:17:04 +0000
Message-ID: <154158.rc800221837@nixpkgs.nixlore.dev>
In-Reply-To: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev> <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r800221837
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "JDSP4Linux";
> +    fetchSubmodules = true;
> +    rev = version;
> +    hash = "sha256-Hkzurr+s+vvSyOMCYH9kHI+nIm6mL9yORGNzY2FXslc=";
> +  };
> +
> +  patches = [
> +    ./0001-Make-project-work-on-nix.patch

Comment why the patches are needed, especially if they are Nix-specific.
