From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_gui: migrate to wxGTK32
Date: Sat, 08 Oct 2022 11:29:51 +0000
Message-ID: <195007.rc990630193@nixpkgs.nixlore.dev>
In-Reply-To: <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
References: <195007@nixpkgs.nixlore.dev> <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195007#discussion_r990630193
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/spatialite-gui/default.nix b/pkgs/applications/gis/spatialite-gui/default.nix
> @@ -19,8 +19,7 @@
>  , proj
>  , sqlite
>  , virtualpg
> -, wxGTK
> -, wxmac
> +, wxGTK32

```suggestion
, wxGTK
```
