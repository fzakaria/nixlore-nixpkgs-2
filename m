From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sget: init at unstable-2022-10-04
Date: Sat, 08 Oct 2022 12:15:59 +0000
Message-ID: <195057.rc990634885@nixpkgs.nixlore.dev>
In-Reply-To: <195057.patch.679cd3462fab@nixpkgs.nixlore.dev>
References: <195057@nixpkgs.nixlore.dev> <195057.patch.679cd3462fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195057#discussion_r990634885
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sget/default.nix b/pkgs/tools/security/sget/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "sget";
> +  version = "unstable-08102022";

```suggestion
  version = "unstable-2022-10-08";
```

Also I generally set the date to the date of the commit im pulling, not the date of the change I'm making
