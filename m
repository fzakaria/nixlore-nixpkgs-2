From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: 0.8.1 -> 0.8.2
Date: Sun, 05 Dec 2021 00:49:25 +0000
Message-ID: <148600.rc762495412@nixpkgs.nixlore.dev>
In-Reply-To: <148600.patch.4972dbf565e1@nixpkgs.nixlore.dev>
References: <148600@nixpkgs.nixlore.dev> <148600.patch.4972dbf565e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148600#discussion_r762495412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
> @@ -5,14 +5,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "waypipe-unstable";

```suggestion
  pname = "waypipe";
```
Does not look like it is unstable.
