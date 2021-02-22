From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zotero: 5.0.89 -> 5.0.95
Date: Mon, 22 Feb 2021 07:30:48 +0000
Message-ID: <113964.rc580032182@nixpkgs.nixlore.dev>
In-Reply-To: <113964.patch.f2f0b83e3fdc@nixpkgs.nixlore.dev>
References: <113964@nixpkgs.nixlore.dev> <113964.patch.f2f0b83e3fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113964#discussion_r580032182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
> @@ -105,31 +105,35 @@ stdenv.mkDerivation rec {
>  
>    installPhase =
>    ''

```suggestion
  installPhase = ''
```
