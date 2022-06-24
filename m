From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Fri, 24 Jun 2022 10:15:40 +0000
Message-ID: <176812.rc905927142@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r905927142
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # --- FAIL: TestTimeEqual (0.00s)
> +  # --- FAIL: TestTimeNaming (0.00s)
> +  # --- FAIL: TestUnhandledError (0.00s)
> +  # --- FAIL: TestUnhandledErrorWithBlacklist (0.00s)
> +  #
> +  doCheck = false;
> +
> +  vendorSha256 = "sha256-Fpl5i+qMvJ/CDh8X0gps9C/BxF7/Uvln+3DpVOXE0WQ=";

Can this be moved up just after `src` please
