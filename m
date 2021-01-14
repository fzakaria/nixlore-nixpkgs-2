From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.16 -> 1.17
Date: Thu, 14 Jan 2021 07:07:17 +0000
Message-ID: <109328.rc557084002@nixpkgs.nixlore.dev>
In-Reply-To: <109328.patch.83a29006d959@nixpkgs.nixlore.dev>
References: <109328@nixpkgs.nixlore.dev> <109328.patch.83a29006d959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109328#discussion_r557084002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
> @@ -8,11 +8,11 @@
>  
>  stdenv.mkDerivation (rec {
>    name = "ed-${version}";

```suggestion
  pname = "ed";
```
