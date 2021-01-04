From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Mon, 04 Jan 2021 15:50:21 +0000
Message-ID: <94561.rc551398864@nixpkgs.nixlore.dev>
In-Reply-To: <94561.rc551139955@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev> <94561.rc551139955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#discussion_r551398864
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${version}"
> +  ];
> +
> +  doCheck = false;

Added a comment.
