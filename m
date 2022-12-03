From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.autopair: init at 1.0.3
Date: Sat, 03 Dec 2022 09:01:55 +0000
Message-ID: <164762.rc1038752274@nixpkgs.nixlore.dev>
In-Reply-To: <164762.patch.ad49258230e4@nixpkgs.nixlore.dev>
References: <164762@nixpkgs.nixlore.dev> <164762.patch.ad49258230e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164762#discussion_r1038752274
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "autopair";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = "autopair.fish";
> +    rev = version;
> +    sha256 = "sha256-l6WJ2kjDO/TnU9FSigjxk5xFp90xl68gDfggkE/wrlM=";

nit
```suggestion
    hash = "sha256-l6WJ2kjDO/TnU9FSigjxk5xFp90xl68gDfggkE/wrlM=";
```
