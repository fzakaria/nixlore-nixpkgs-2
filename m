From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-v2ray-plugin: init at 1.3.1
Date: Mon, 17 Aug 2020 00:56:56 +0000
Message-ID: <95567.rc471184451@nixpkgs.nixlore.dev>
In-Reply-To: <95567.r468114480@nixpkgs.nixlore.dev>
References: <95567@nixpkgs.nixlore.dev> <95567.r468114480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95567#discussion_r471184451
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray-plugin/default.nix b/pkgs/tools/networking/v2ray-plugin/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "v2ray-plugin";
> +  version = "v1.3.1";

```suggestion
  version = "1.3.1";
```
