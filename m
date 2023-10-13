From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalk: init at 5.0
Date: Fri, 13 Oct 2023 09:47:08 +0000
Message-ID: <260590.rc1358042081@nixpkgs.nixlore.dev>
In-Reply-To: <260590@nixpkgs.nixlore.dev>
References: <260590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260590#discussion_r1358042081
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
> @@ -0,0 +1,25 @@
> +let
> +  nixpkgs = import <nixpkgs> {  };
> +
> +in
> +  with nixpkgs;

Please mention the inputs:

```suggestion
{ lib
, stdenv
, fetchurl
, libnet
...
}:
```
