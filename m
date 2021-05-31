From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Mon, 31 May 2021 11:45:19 +0000
Message-ID: <125070.rc642427262@nixpkgs.nixlore.dev>
In-Reply-To: <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev> <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#discussion_r642427262
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nvfancontrol";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "foucault";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
