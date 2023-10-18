From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Wed, 18 Oct 2023 15:05:38 +0000
Message-ID: <259196.rc1364046236@nixpkgs.nixlore.dev>
In-Reply-To: <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.patch.e103c5cfcf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1364046236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1184,6 +1184,7 @@
>    ./services/system/saslauthd.nix
>    ./services/system/self-deploy.nix
>    ./services/system/systembus-notify.nix
> +  ./services/system/systemd-lock-handler

```suggestion
  ./services/system/systemd-lock-handler.nix
```
normally we place the files like this
