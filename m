From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-tools: init at 0.12.1
Date: Tue, 10 Jan 2023 21:29:37 +0000
Message-ID: <208433.rc1066365244@nixpkgs.nixlore.dev>
In-Reply-To: <208433.patch.1497498503e3@nixpkgs.nixlore.dev>
References: <208433@nixpkgs.nixlore.dev> <208433.patch.1497498503e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208433#discussion_r1066365244
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/alice-tools/default.nix b/pkgs/tools/games/alice-tools/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = version;
> +    fetchSubmodules = true;
> +    hash = "sha256-uXiNNneAOTDupgc+ZvaeRNbEQFJBv4ppdEc3kZeUsg8=";
> +  };
> +
> +  patches = [
> +    # Improves DCF & PCF parsing
> +    # Remove when version > 0.12.1

Remove one or both of these patches? We probably should clarify if this comment extends to both patches
