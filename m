From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Fri, 09 Sep 2022 12:24:14 +0000
Message-ID: <190172.rc967011570@nixpkgs.nixlore.dev>
In-Reply-To: <190172.rc965314135@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.rc965314135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r967011570
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "FreshRSS";
> +    repo = "FreshRSS";
> +    rev = version;
> +    sha256 = "sha256-UUDMYgYPvIuL5Jw2fFhJGoJ4KLNUBpk2pPc2UNa+ZSE=";
> +  };
> +
> +  #passthru.tests = nixosTests.freshrss;

was commented out while developing.
