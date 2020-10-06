From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.plexapi: 3.6.0 -> 4.1.2
Date: Tue, 06 Oct 2020 17:04:15 +0000
Message-ID: <99699.rc500457939@nixpkgs.nixlore.dev>
In-Reply-To: <99699.patch.1df4a1be71b7@nixpkgs.nixlore.dev>
References: <99699@nixpkgs.nixlore.dev> <99699.patch.1df4a1be71b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99699#discussion_r500457939
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
> @@ -3,13 +3,13 @@
>  
>  buildPythonPackage rec {
>    pname = "PlexAPI";
> -  version = "3.6.0";
> +  version = "4.1.2";

```suggestion
  version = "4.1.2";
  disabled = isPy27;
```
