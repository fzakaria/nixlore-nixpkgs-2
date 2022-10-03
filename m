From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamlink: 3.2.0 -> 5.0.1; pythonPackages.versioningit: init at 2.0.1
Date: Mon, 03 Oct 2022 21:08:25 +0000
Message-ID: <180910.rc986230221@nixpkgs.nixlore.dev>
In-Reply-To: <180910.patch.2034a3da5a01@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev> <180910.patch.2034a3da5a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910#discussion_r986230221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
> @@ -6,11 +6,13 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "streamlink";
> -  version = "3.2.0";
> +  version = "5.0.1";
> +  disabled = python3Packages.pythonOlder "3.8";

```suggestion
```
that is never the case
