From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: token file
Date: Sat, 05 Jun 2021 22:52:36 +0000
Message-ID: <125205.rc646045313@nixpkgs.nixlore.dev>
In-Reply-To: <125205.patch.11a38f62f0bf@nixpkgs.nixlore.dev>
References: <125205@nixpkgs.nixlore.dev> <125205.patch.11a38f62f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125205#discussion_r646045313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -35,10 +35,20 @@ in
>  
>      token = mkOption {
>        type = types.str;

```suggestion
      type = types.nullOr types.str;
```
