From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trf: init at 4.09.1
Date: Sun, 19 Mar 2023 12:52:55 +0000
Message-ID: <221969.rc1141354102@nixpkgs.nixlore.dev>
In-Reply-To: <221969.rc1141346112@nixpkgs.nixlore.dev>
References: <221969@nixpkgs.nixlore.dev> <221969.rc1141346112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221969#discussion_r1141354102
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trf/default.nix b/pkgs/applications/science/biology/trf/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "trf";
> +  version = "4.09.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Benson-Genomics-Lab";
> +    repo = pname;

There are fewer examples of 'repo = pname;' in the nixpkgs code, so it seems better to define it explicitly.
Is there any documentation recommending this?
