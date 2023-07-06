From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Thu, 06 Jul 2023 19:00:35 +0000
Message-ID: <234486.rc1254813505@nixpkgs.nixlore.dev>
In-Reply-To: <234486.rc1254766452@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.rc1254766452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1254813505
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "cartridges";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kra-mo";
> +    repo = "cartridges";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-ApPO8OhKVg4Wcp+oYHLcgLksi0muOpGlv/p0zsKxTM4=";

thanks for catching this! i was using `nurl` and forgot to put a space between the repo url and the tag :/
