From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nimdow: init at 0.7.36
Date: Sun, 12 Mar 2023 13:41:45 +0000
Message-ID: <220706.rc1133257977@nixpkgs.nixlore.dev>
In-Reply-To: <220706.patch.494b981b6a5f@nixpkgs.nixlore.dev>
References: <220706@nixpkgs.nixlore.dev> <220706.patch.494b981b6a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220706#discussion_r1133257977
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/nimdow.nix b/nixos/modules/services/x11/window-managers/nimdow.nix
> @@ -0,0 +1,25 @@
> [...]
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.nimdow.enable = mkEnableOption (lib.mdDoc "nimdow");
> +  };
> +
> +  ###### implementation

```suggestion
```
