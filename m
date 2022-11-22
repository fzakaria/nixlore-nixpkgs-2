From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-forgit: init at 22.11.0
Date: Tue, 22 Nov 2022 22:19:36 +0000
Message-ID: <202192.rc1029872871@nixpkgs.nixlore.dev>
In-Reply-To: <202192.patch.b40da0c8f5cf@nixpkgs.nixlore.dev>
References: <202192@nixpkgs.nixlore.dev> <202192.patch.b40da0c8f5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202192#discussion_r1029872871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-forgit/default.nix b/pkgs/shells/zsh/zsh-forgit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zsh-forgit";
> +  version = "22.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wfxr";
> +    repo = "forgit";
> +    rev = "${version}";

```suggestion
    rev = version;
```
