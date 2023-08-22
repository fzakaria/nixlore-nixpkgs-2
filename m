From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: init at 0.1.3
Date: Tue, 22 Aug 2023 10:32:43 +0000
Message-ID: <250697.rc1301442811@nixpkgs.nixlore.dev>
In-Reply-To: <250697.rc1301384878@nixpkgs.nixlore.dev>
References: <250697@nixpkgs.nixlore.dev> <250697.rc1301384878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250697#discussion_r1301442811
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sxyazi";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-IUE2846AltYyEefkavCJOEak9mW0wygojWsucwUEgh4=";
> +  };
> +
> +  postPatch =

I have make changes for it, and works fine.
