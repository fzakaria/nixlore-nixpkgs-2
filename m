From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witness: init at 0.1.1
Date: Mon, 07 Feb 2022 04:17:54 +0000
Message-ID: <158438.rc800305415@nixpkgs.nixlore.dev>
In-Reply-To: <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
References: <158438@nixpkgs.nixlore.dev> <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158438#discussion_r800305415
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/witness/default.nix b/pkgs/tools/security/witness/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "witness";
> +  version = "0.1.1";
> +
> +  outputs = [ "out" ];
> +

Default, not needed.
```suggestion
```
