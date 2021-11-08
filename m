From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 10:49:43 +0000
Message-ID: <145004.rc744607020@nixpkgs.nixlore.dev>
In-Reply-To: <145004.rc744606530@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev> <145004.rc744606530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#discussion_r744607020
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -36,26 +37,11 @@ let
>      ];
>    };
>  
> -  yarnDeps = mkYarnModules {

I am aware of that, thanks :)
