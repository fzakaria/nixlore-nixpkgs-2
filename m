From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New games!
Date: Mon, 10 Jan 2022 23:03:32 +0000
Message-ID: <154331.rc781640059@nixpkgs.nixlore.dev>
In-Reply-To: <154331.rc781626802@nixpkgs.nixlore.dev>
References: <154331@nixpkgs.nixlore.dev> <154331.rc781626802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154331#discussion_r781640059
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blockattack/default.nix b/pkgs/games/blockattack/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blockattack";
> +  version = "2.7.0";
> +
> +  src = fetchFromGitHub {
> +    name = "${pname}-${version}";

Completely optional, but helpful. It is better than read `/nix/store/giantHash-source` in the logs.
