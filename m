From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: init at 504
Date: Tue, 05 Sep 2023 09:46:42 +0000
Message-ID: <225951.rc1315656719@nixpkgs.nixlore.dev>
In-Reply-To: <225951.rc1315374072@nixpkgs.nixlore.dev>
References: <225951@nixpkgs.nixlore.dev> <225951.rc1315374072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225951#discussion_r1315656719
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tableplus/default.nix b/pkgs/applications/misc/tableplus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-YFUquv71QFEnlmh93+HsFN6XtgoUx6CMOVqfdWAIWfo=";
> +  };
> +
> +  sourceRoot = "TablePlus.app";
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  installPhase = ''

Thank you for all your great explanations. I will apply this to my other open prs as well. 🙇
