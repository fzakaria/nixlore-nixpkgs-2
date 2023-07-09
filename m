From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-client: 0.5.11 -> 0.5.12, add gitUpdater
Date: Sun, 09 Jul 2023 18:31:34 +0000
Message-ID: <236759.rc1257524589@nixpkgs.nixlore.dev>
In-Reply-To: <236759.rc1254900746@nixpkgs.nixlore.dev>
References: <236759@nixpkgs.nixlore.dev> <236759.rc1254900746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236759#discussion_r1257524589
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

@SuperSandro2000 sorry to ping you since I know you're busy, but could you help point me in the right direction?
