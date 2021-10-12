From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: 1.6.1-20f4dbb0 -> 1.6.2-b5029032
Date: Tue, 12 Oct 2021 18:25:39 +0000
Message-ID: <141310.rc727389361@nixpkgs.nixlore.dev>
In-Reply-To: <141310.patch.ee1e2d645168@nixpkgs.nixlore.dev>
References: <141310@nixpkgs.nixlore.dev> <141310.patch.ee1e2d645168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141310#discussion_r727389361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hubstaff/default.nix b/pkgs/applications/misc/hubstaff/default.nix
> @@ -4,9 +4,9 @@
>  , curl, writeShellScript, common-updater-scripts }:
>  
>  let
> -  url = "https://hubstaff-production.s3.amazonaws.com/downloads/HubstaffClient/Builds/Release/1.6.1-20f4dbb0/Hubstaff-1.6.1-20f4dbb0.sh";
> -  version = "1.6.1-20f4dbb0";
> -  sha256 = "097hpr4sjh14pidflvs8n1mkjpmij9l2vaan4m82vjrr0qdqi8qy";
> +  url = "https://hubstaff-production.s3.amazonaws.com/downloads/HubstaffClient/Builds/Release/1.6.2-b5029032/Hubstaff-1.6.2-b5029032.sh";
> +  version = "1.6.2-b5029032";

```suggestion
  url = "https://hubstaff-production.s3.amazonaws.com/downloads/HubstaffClient/Builds/Release/${version}/Hubstaff-${version}.sh";
  version = "1.6.2-b5029032";
```
