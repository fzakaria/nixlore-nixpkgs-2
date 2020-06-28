From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: unstable-2020-03-25 -> v1.0.0-beta4
Date: Sun, 28 Jun 2020 15:43:32 +0000
Message-ID: <91728.rc446665909@nixpkgs.nixlore.dev>
In-Reply-To: <91728.patch.c7f29765fe65@nixpkgs.nixlore.dev>
References: <91728@nixpkgs.nixlore.dev> <91728.patch.c7f29765fe65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91728#discussion_r446665909
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "age";
> -  version = "unstable-2020-03-25";
> +  version = "v1.0.0-beta4";

```suggestion
  version = "1.0.0-beta4";
```
