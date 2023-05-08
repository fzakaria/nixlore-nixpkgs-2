From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.21.4
Date: Mon, 08 May 2023 14:03:30 +0000
Message-ID: <230566.rc1187488489@nixpkgs.nixlore.dev>
In-Reply-To: <230566.patch.911d3eacc6dc@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev> <230566.patch.911d3eacc6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566#discussion_r1187488489
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oelint-adv/default.nix b/pkgs/development/tools/oelint-adv/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +  pythonRelaxDeps = true;
> +
> +  propagatedBuildInputs = [ anytree colorama oelint-parser urllib3 ];
> +
> +  # Currently fails due to various issues

Also here an upstream issue link or more precise error message would be helpful
