From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 08:30:18 +0000
Message-ID: <111405.rc567388314@nixpkgs.nixlore.dev>
In-Reply-To: <111405.patch.be212428d381@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.patch.be212428d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567388314
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule rec {
> +  pname = "gomacro";
> +  version = "2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "cosmos72";
> +    repo = "gomacro";
> +    rev = "b4c3ab9b218fd12f22759354f4f3e37635828d1f";

If the mentioned change from above is used. 

```suggestion
    inherit rev;
```
