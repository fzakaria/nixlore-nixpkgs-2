From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Wed, 19 Jul 2023 21:53:26 +0000
Message-ID: <244417.rc1268710328@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1268710328
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "radicle-dev";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-LS6zYpMg0LanRL2M8ioGG8Ys07TPT/3hP7geEGehwxg=";
> +    repo = "heartwood";
> +    rev = "b27313bc5c703c8a25343176c620c8652b815abc";
> +    sha256 = "sha256-WyLqTOF1TOuRD4/aTikeOR446fd00opryiUnAdPfA9Q=";

To be consistent with `cargoHash`:
```suggestion
    hash = "sha256-WyLqTOF1TOuRD4/aTikeOR446fd00opryiUnAdPfA9Q=";
```
