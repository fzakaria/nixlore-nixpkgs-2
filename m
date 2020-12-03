From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Thu, 03 Dec 2020 20:48:32 +0000
Message-ID: <93365.rc535593896@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r535593896
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  spacevimdir = format.generate "init.toml" spacevim_config;
> +in mkDerivation {
> +  pname = "spacevim";
> +  version = "v1.5.0";
> +  src = fetchFromGitHub {
> +    owner = "SpaceVim";
> +    repo = "SpaceVim";
> +    rev = "v1.5.0";

```suggestion
    rev = "v${version}";
```
