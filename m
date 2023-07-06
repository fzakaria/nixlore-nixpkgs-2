From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-client: 0.5.11 -> 0.5.12, add gitUpdater
Date: Thu, 06 Jul 2023 20:49:36 +0000
Message-ID: <236759.rc1254904105@nixpkgs.nixlore.dev>
In-Reply-To: <236759.rc1254900746@nixpkgs.nixlore.dev>
References: <236759@nixpkgs.nixlore.dev> <236759.rc1254900746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236759#discussion_r1254904105
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
> @@ -56,6 +57,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "aw_client" ];
>  
> +  passthru.updateScript = gitUpdater {

Is it generally better to use nix-update if both nix-update and gitUpdater work? Do I need to set updateScript if either work? I can't find any guidelines on if I should set the variable and what to set it to.
