From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.autopair-fish: init at 1.0.4
Date: Fri, 29 Jul 2022 21:52:49 +0000
Message-ID: <176884.rc933637921@nixpkgs.nixlore.dev>
In-Reply-To: <176884.patch.a3ced279adfd@nixpkgs.nixlore.dev>
References: <176884@nixpkgs.nixlore.dev> <176884.patch.a3ced279adfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176884#discussion_r933637921
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/autopair-fish.nix b/pkgs/shells/fish/plugins/autopair-fish.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildFishPlugin rec {
> +  pname = "autopair.fish";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = "autopair.fish";

```suggestion
    repo = pname;
```
