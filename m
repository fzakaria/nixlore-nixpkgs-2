From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BCHD: init at 0.18.1
Date: Mon, 02 May 2022 20:11:17 +0000
Message-ID: <171026.rc863154947@nixpkgs.nixlore.dev>
In-Reply-To: <171026.patch.2b13878dac64@nixpkgs.nixlore.dev>
References: <171026@nixpkgs.nixlore.dev> <171026.patch.2b13878dac64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171026#discussion_r863154947
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bchd/default.nix b/pkgs/applications/blockchains/bchd/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +buildGoModule rec {
> +  pname = "BCHD";

```suggestion
  pname = "bchd";
```

see https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
