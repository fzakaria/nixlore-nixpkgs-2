From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 10:49:05 +0000
Message-ID: <145004.rc744606530@nixpkgs.nixlore.dev>
In-Reply-To: <145004.patch.71293a3daa25@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev> <145004.patch.71293a3daa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#discussion_r744606530
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -36,26 +37,11 @@ let
>      ];
>    };
>  
> -  yarnDeps = mkYarnModules {

Just to let you know. I have a pending PR on plausible to update it to 1.4.0, it's ready but needs approval. If you don't mind, you'll need to wait a bit until it's merged then you'll be able to rebase.
