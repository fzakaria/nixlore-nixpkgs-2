From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mesos: 1.4.1 -> 1.10.0
Date: Mon, 17 Aug 2020 00:35:00 +0000
Message-ID: <95631.rc471181223@nixpkgs.nixlore.dev>
In-Reply-To: <95631.patch.de03deb11e15@nixpkgs.nixlore.dev>
References: <95631@nixpkgs.nixlore.dev> <95631.patch.de03deb11e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95631#discussion_r471181223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/default.nix b/pkgs/applications/networking/cluster/mesos/default.nix
> @@ -25,23 +25,23 @@ let
> [...]
>      # TODO: is this still needed?
>      ./rb36610.patch
>  
> -    # see https://github.com/cstrahan/mesos/tree/nixos-${version}
> +    # see https://github.com/ludovicc/mesos/tree/nixos-${version}
>      ./nixos.patch
>    ];
>    nativeBuildInputs = [

to solve your immediate issue
```suggestion
  nativeBuildInputs = [
    python2.pkgs.protobuf
```
