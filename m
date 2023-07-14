From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: init at 3.4.1
Date: Fri, 14 Jul 2023 15:54:45 +0000
Message-ID: <214699.rc1263889609@nixpkgs.nixlore.dev>
In-Reply-To: <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
References: <214699@nixpkgs.nixlore.dev> <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214699#discussion_r1263889609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "berry";
> +    rev = "@yarnpkg/cli/${version}";
> +    hash = "sha256-eBBB/F+mnGi93Qf23xgt306/ogoV76RXOM90O14u5Tw=";
> +  };
> +
> +  buildInputs = [
> +    nodejs
> +    yarn

yarn should go to nativeBuildInputs
