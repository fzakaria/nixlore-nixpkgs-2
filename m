From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tumiki-fighters: init at 0.21
Date: Sat, 05 Jun 2021 18:10:42 +0000
Message-ID: <125692.rc646019598@nixpkgs.nixlore.dev>
In-Reply-To: <125692.patch.3a9b42c07e1e@nixpkgs.nixlore.dev>
References: <125692@nixpkgs.nixlore.dev> <125692.patch.3a9b42c07e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125692#discussion_r646019598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tumiki-fighters/default.nix b/pkgs/games/tumiki-fighters/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +};
> +
> +in stdenv.mkDerivation {
> +  pname = "tumiki-fighters";
> +  version = "0.21";
> +
> +  src = fetchurl {
> +    url = "http://abagames.sakura.ne.jp/windows/tf0_21.zip";

404s for me.
