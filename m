From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Wed, 06 Jan 2021 13:38:31 +0000
Message-ID: <91825.rc552619345@nixpkgs.nixlore.dev>
In-Reply-To: <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev> <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#discussion_r552619345
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/default.nix b/pkgs/applications/networking/bee/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "bee";
> +  version = "0.1.0";

```suggestion
  version = "0.4.1";
```
