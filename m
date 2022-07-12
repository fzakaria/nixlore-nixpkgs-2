From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmonadctl: init at 0.17.0
Date: Tue, 12 Jul 2022 04:30:50 +0000
Message-ID: <181163.rc918537730@nixpkgs.nixlore.dev>
In-Reply-To: <181163.patch.2ae2e9500d12@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev> <181163.patch.2ae2e9500d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163#discussion_r918537730
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xmonad/xmonadctl.nix b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xmonad";
> +    repo = "xmonad-contrib";
> +    rev = "v${version}";
> +    sha256 = "142ycg7dammq98drimv6xbih8dla9qindxds9fgkspmrrils3sar";
> +  };
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
