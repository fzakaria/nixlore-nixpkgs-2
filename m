From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorestic: init at 1.2.0
Date: Sat, 18 Sep 2021 03:04:52 +0000
Message-ID: <138350.rc711431049@nixpkgs.nixlore.dev>
In-Reply-To: <138350.rc711426029@nixpkgs.nixlore.dev>
References: <138350@nixpkgs.nixlore.dev> <138350.rc711426029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138350#discussion_r711431049
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +buildGoModule rec {
> +  name = "autorestic";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cupcakearmy";
> +    repo = "${name}";

`pname` is the same as `"${pname}"` here since it is already a string
