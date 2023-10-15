From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 15 Oct 2023 00:41:19 +0000
Message-ID: <259855.rc1359692990@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1359664514@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1359664514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1359692990
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    pkg="${pname}"
> +    mkdir -p $out/opt/$pkg
> +    cp -r ./ $out/opt/$pkg
> +
> +    install -d "$out/usr/bin"

No, you are right, I will change that to mkdir
