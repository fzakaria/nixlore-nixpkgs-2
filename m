From: "justinlime" <justinlime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrrtest: init at 2.1.0
Date: Sun, 06 Aug 2023 22:16:33 +0000
Message-ID: <247396.rc1285268462@nixpkgs.nixlore.dev>
In-Reply-To: <247396.rc1285145057@nixpkgs.nixlore.dev>
References: <247396@nixpkgs.nixlore.dev> <247396.rc1285145057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247396#discussion_r1285268462
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vrrtest/default.nix b/pkgs/tools/video/vrrtest/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ zip ];
> +
> +  buildPhase = ''
> +    zip -9 -r vrrtest.love .

zips the repo as a .love file, which is executed by the love engine
