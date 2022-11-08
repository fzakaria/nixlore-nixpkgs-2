From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockstarter: init at unstable-2022-10-26
Date: Tue, 08 Nov 2022 11:50:23 +0000
Message-ID: <200139.rc1016517297@nixpkgs.nixlore.dev>
In-Reply-To: <200139.patch.0c540ad804af@nixpkgs.nixlore.dev>
References: <200139@nixpkgs.nixlore.dev> <200139.patch.0c540ad804af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200139#discussion_r1016517297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/dockstarter/default.nix b/pkgs/tools/virtualization/dockstarter/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ghostwriters";
> +    repo = pname;
> +    rev = "a1b6b6e29aa135c2a61ea67ca05e9e034856ca08";
> +    hash = "sha256-G26DFme6YaizdE5oHBo/IqV+1quu07Bp+IykXtO/GgA=";
> +  };
> +
> +  doBuild = false;

```suggestion
  dontBuild = false;
```
