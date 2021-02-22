From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 17:52:25 +0000
Message-ID: <114000.rc580458375@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc580442233@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc580442233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r580458375
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,119 @@
> [...]
> +    "dev"
> +  ];
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "plymouth";
> +    repo = "plymouth";
> +    rev = "c4ced2a2d70edea7fbb95274aa1d01d95928df1b";

It’s the commit where [!125 Use fallback image if BGRT is not supported](https://gitlab.freedesktop.org/plymouth/plymouth/-/merge_requests/125) was merged.
