From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redli: init at 0.5.2
Date: Sun, 08 May 2022 17:18:28 +0000
Message-ID: <156740.rc867519279@nixpkgs.nixlore.dev>
In-Reply-To: <156740.patch.a504cc120400@nixpkgs.nixlore.dev>
References: <156740@nixpkgs.nixlore.dev> <156740.patch.a504cc120400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156740#discussion_r867519279
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redli/default.nix b/pkgs/tools/networking/redli/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +buildGoModule rec {
> +  name = "redli";

```suggestion
  pname = "redli";
```
