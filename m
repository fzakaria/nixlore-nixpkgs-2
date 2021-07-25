From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 22:24:14 +0000
Message-ID: <131493.rc676210321@nixpkgs.nixlore.dev>
In-Reply-To: <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev> <131493.patch.045d6f35d92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#discussion_r676210321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/polymake/default.nix b/pkgs/applications/science/math/polymake/default.nix
> @@ -38,8 +45,8 @@ stdenv.mkDerivation rec {
>  
>    meta = {

```suggestion
  meta = with lib; {
```
