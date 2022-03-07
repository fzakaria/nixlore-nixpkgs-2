From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haste-server: init at 3dcc43578b99dbafac35dece9d774ff2af39e8d0
Date: Mon, 07 Mar 2022 13:55:53 +0000
Message-ID: <162509.rc820725833@nixpkgs.nixlore.dev>
In-Reply-To: <162509.rc820644786@nixpkgs.nixlore.dev>
References: <162509@nixpkgs.nixlore.dev> <162509.rc820644786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162509#discussion_r820725833
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/haste-server/default.nix b/pkgs/servers/haste-server/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, makeWrapper
> +, nodejs
> +, pkgs
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "haste-server";
> +  version = "3dcc43578b99dbafac35dece9d774ff2af39e8d0";

See https://github.com/NixOS/nixpkgs/pull/162509#issuecomment-1057166504

If you figure out how to make update script be able to convert date into ref and back, go for it, but I for one think that's lunacy.
