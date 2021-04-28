From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 28 Apr 2021 06:38:38 +0000
Message-ID: <119719.rc621857368@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc621578308@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc621578308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r621857368
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafile-server";
> +    rev = "v${version}-server";
> +    sha256 = "1lmp3hld3sgfjbzzv0vigpfgyrx37277wwdg2bvm5ipl9as2jga8";
> +  };
> +
> +  patches = [ ./recent-libevhtp.patch ];

@schmittlauch I've reverted to using the seafile fork.
Relying on an up-to-date libevhtp would be nice though, could this patch be upstreamed?
