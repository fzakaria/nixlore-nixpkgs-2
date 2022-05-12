From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: 0.3.2 -> 0.3.3
Date: Thu, 12 May 2022 15:50:36 +0000
Message-ID: <172712.rc871551234@nixpkgs.nixlore.dev>
In-Reply-To: <172712.patch.975d83404184@nixpkgs.nixlore.dev>
References: <172712@nixpkgs.nixlore.dev> <172712.patch.975d83404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172712#discussion_r871551234
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/deps.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/deps.nix
> @@ -1105,3 +1105,4 @@
>  
>    ];
>    }
> +

I think this extra blank line is breaking the Editor Config checks.
