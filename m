From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.hydro: init at d487506
Date: Thu, 10 Mar 2022 12:34:18 +0000
Message-ID: <163325.rc823671352@nixpkgs.nixlore.dev>
In-Reply-To: <163325.patch.187d099a89e8@nixpkgs.nixlore.dev>
References: <163325@nixpkgs.nixlore.dev> <163325.patch.187d099a89e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163325#discussion_r823671352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "hydro";
> +  version = "d4875065ceea226f58ead97dd9b2417937344d6e";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = "hydro";
> +    rev = "${version}";

```suggestion
    rev = version;
```
