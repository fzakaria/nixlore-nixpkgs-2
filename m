From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Thu, 30 Sep 2021 16:09:46 +0000
Message-ID: <139573.rc719558780@nixpkgs.nixlore.dev>
In-Reply-To: <139573.rc719503426@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.rc719503426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719558780
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +     runHook preInstall
> +
> +     mkdir -p $out/bin/
> +     cp BQN -t $out/bin/
> +     ln -s $out/bin/BQN $out/bin/bqn

There are many tutorials on the internet that employ both.
