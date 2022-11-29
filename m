From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix nginx test
Date: Tue, 29 Nov 2022 21:44:44 +0000
Message-ID: <203629.rc1035314907@nixpkgs.nixlore.dev>
In-Reply-To: <203629.patch.604221bfc1b2@nixpkgs.nixlore.dev>
References: <203629@nixpkgs.nixlore.dev> <203629.patch.604221bfc1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203629#discussion_r1035314907
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -94,8 +94,8 @@ rec {
>      extraCommands = ''
>        # nginx still tries to read this directory even if error_log
>        # directive is specifying another file :/
> +      mkdir -p tmp

```suggestion
    extraCommands = ''
      mkdir -p tmp

      # nginx still tries to read this directory even if error_log
      # directive is specifying another file :/
```
