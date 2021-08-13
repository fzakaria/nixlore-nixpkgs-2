From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfc: 1.7.1 -> 1.8.0
Date: Fri, 13 Aug 2021 23:47:06 +0000
Message-ID: <133805.rc688829119@nixpkgs.nixlore.dev>
In-Reply-To: <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
References: <133805@nixpkgs.nixlore.dev> <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133805#discussion_r688829119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
