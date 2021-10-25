From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Mon, 25 Oct 2021 20:06:17 +0000
Message-ID: <142695.rc735921717@nixpkgs.nixlore.dev>
In-Reply-To: <142695.rc735370931@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev> <142695.rc735370931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#discussion_r735921717
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "sha256-FAbdLf0XiUXGltAgmq33Wqv6PFo/5qCv62UxXnj3SgI=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ fontforge ];
> +
> +  format = "other";
> +
> +  patchPhase = ''

thanks
