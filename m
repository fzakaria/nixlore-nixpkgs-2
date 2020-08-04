From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navi: init at 2.7.1
Date: Tue, 04 Aug 2020 07:48:07 +0000
Message-ID: <94469.rc464864070@nixpkgs.nixlore.dev>
In-Reply-To: <94469.patch.2ddf5fc2e4cd@nixpkgs.nixlore.dev>
References: <94469@nixpkgs.nixlore.dev> <94469.patch.2ddf5fc2e4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94469#discussion_r464864070
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "12p9l41k7isaapr0xbsm7brkjrv7i8826y029i12psz92nsynk29";
> +  };
> +
> +  cargoSha256 = "11dc3gc7fyikbbgacmljhysr2sl7lmq6w3bsfcf2cqny39r25yp0";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''

Upstream also provides shell completion files:

https://github.com/denisidoro/navi/tree/master/shell

You install install them using `installShellCompletion` after putting `installShellFiles` in `nativeBuildInputs`.
