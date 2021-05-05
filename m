From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Wed, 05 May 2021 09:27:08 +0000
Message-ID: <121497.rc626411795@nixpkgs.nixlore.dev>
In-Reply-To: <121497.rc626398247@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev> <121497.rc626398247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#discussion_r626411795
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "goss";
> +  version = "0.3.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "aelsabbahy";
> +    repo = "goss";

Nice !
