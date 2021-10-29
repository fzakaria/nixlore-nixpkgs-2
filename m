From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Fri, 29 Oct 2021 01:55:21 +0000
Message-ID: <143121.rc738882803@nixpkgs.nixlore.dev>
In-Reply-To: <143121.patch.b04d7677e6c5@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev> <143121.patch.b04d7677e6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#discussion_r738882803
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -4,7 +4,7 @@ with python3Packages;
>  
>  toPythonModule (buildPythonApplication rec {
>    pname = "searx";
> -  version = "1.0.0";
> +  version = "1.0.1";

with the version update, you probably have to update the sha256 here
https://github.com/NixOS/nixpkgs/pull/143121/files#diff-5b65f19151ec380496d1d68fc403c6aaa76afa8ed44b5b682706f59e970b2b13R14
what you need to do basically is make it an empty string, then build the application then it complains and tells you the right sha256, then you replace the string with that. Let me know if this is too vague.
