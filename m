From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxsession: init at 0.5.5
Date: Mon, 18 Jan 2021 16:30:15 +0000
Message-ID: <93645.rc559683638@nixpkgs.nixlore.dev>
In-Reply-To: <93645.rc545722091@nixpkgs.nixlore.dev>
References: <93645@nixpkgs.nixlore.dev> <93645.rc545722091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93645#discussion_r559683638
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxsession/default.nix b/pkgs/desktops/lxde/core/lxsession/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lxde";
> +    repo = "lxsession";
> +    rev = version;
> +    sha256 = "17sqsx57ymrimm5jfmcyrp7b0nzi41bcvpxsqckmwbhl19g6c17d";
> +  };
> +
> +  patches = [ ./xmlcatalog_patch.patch ];

It was commenting a few lines, but I made it to delete these lines for more readability.
