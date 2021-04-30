From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 08:17:35 +0000
Message-ID: <121226.rc623699992@nixpkgs.nixlore.dev>
In-Reply-To: <121226.patch.31a32eeed3f1@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.patch.31a32eeed3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623699992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -163,6 +163,7 @@
>    ./programs/partition-manager.nix
>    ./programs/plotinus.nix
>    ./programs/proxychains.nix
> +  ./programs/phosh-ui.nix

Why not
```suggestion
  ./programs/phosh.nix
```
?
