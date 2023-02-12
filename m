From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: init at 38.5
Date: Sun, 12 Feb 2023 02:39:33 +0000
Message-ID: <215481.rc1103725158@nixpkgs.nixlore.dev>
In-Reply-To: <215481.rc1103699720@nixpkgs.nixlore.dev>
References: <215481@nixpkgs.nixlore.dev> <215481.rc1103699720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215481#discussion_r1103725158
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeshark/default.nix b/pkgs/applications/networking/cluster/kubeshark/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ldflags = [
> +   "-s" "-w"
> +   "-X github.com/kubeshark/kubeshark/misc.GitCommitHash=${src.rev}"
> +   "-X github.com/kubeshark/kubeshark/misc.Branch=master"
> +   "-X github.com/kubeshark/kubeshark/misc.BuildTimestamp=0"
> +   "-X github.com/kubeshark/kubeshark/misc.Platform=unknown"
> +   "-X github.com/kubeshark/kubeshark/misc.Ver=${version}"
> +  ];

thanks @sikmir
