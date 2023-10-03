From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Tue, 03 Oct 2023 12:42:11 +0000
Message-ID: <258341.rc1344036938@nixpkgs.nixlore.dev>
In-Reply-To: <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev> <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#discussion_r1344036938
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -0,0 +1,63 @@
> +{
> +  lib,

Nit: These parameters are commonly formatted this way

```
{ a
, b
, c
```
