From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2: init at 0.0.13
Date: Wed, 23 Nov 2022 02:59:30 +0000
Message-ID: <202355.rc1029983616@nixpkgs.nixlore.dev>
In-Reply-To: <202355.patch.9044046541f7@nixpkgs.nixlore.dev>
References: <202355@nixpkgs.nixlore.dev> <202355.patch.9044046541f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202355#discussion_r1029983616
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X oss.terrastruct.com/d2/lib/version.Version=${version}"
> +  ];
> +
> +  subPackages = [ "cmd/d2" ];
> +

Please install `ci/release/template/man/d2.1` to manpages.
