From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-client: 0.5.11 -> 0.5.12, add gitUpdater
Date: Thu, 06 Jul 2023 20:45:23 +0000
Message-ID: <236759.rc1254900746@nixpkgs.nixlore.dev>
In-Reply-To: <236759.patch.40e3e640dd50@nixpkgs.nixlore.dev>
References: <236759@nixpkgs.nixlore.dev> <236759.patch.40e3e640dd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236759#discussion_r1254900746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
> @@ -56,6 +57,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "aw_client" ];
>  
> +  passthru.updateScript = gitUpdater {

you can just use nix-update
