From: "tkellogg" <tkellogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Sat, 08 Jan 2022 15:24:12 +0000
Message-ID: <153803.rc780678149@nixpkgs.nixlore.dev>
In-Reply-To: <153803.rc780608225@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.rc780608225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780678149
X-GitHub-Login: tkellogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "You shouldn't ever lose your work if you're using Git.";

yeah that's fine
