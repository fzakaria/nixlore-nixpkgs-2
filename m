From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/k3s: Update service to match upstream
Date: Fri, 09 Apr 2021 11:43:48 +0000
Message-ID: <103228.rc610559624@nixpkgs.nixlore.dev>
In-Reply-To: <103228.rc523892718@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev> <103228.rc523892718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228#discussion_r610559624
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -87,6 +88,10 @@ in
>          Delegate = "yes";
>          Restart = "always";
>          RestartSec = "5s";
> +        LimitNOFILE = 1048576;

Looks good to me.
