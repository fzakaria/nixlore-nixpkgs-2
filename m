From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Mon, 13 Jul 2020 14:04:17 +0000
Message-ID: <91825.rc453673983@nixpkgs.nixlore.dev>
In-Reply-To: <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev> <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#discussion_r453673983
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/default.nix b/pkgs/applications/networking/bee/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "bee-${version}";

```suggestion
  pname = "bee";
```
The `name` will be `${pname}-${version}` automatically.
