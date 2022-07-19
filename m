From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/etcd: refactor, tests and bumps
Date: Tue, 19 Jul 2022 04:42:53 +0000
Message-ID: <146331.rc924053356@nixpkgs.nixlore.dev>
In-Reply-To: <146331.rc923894290@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev> <146331.rc923894290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331#discussion_r924053356
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -39,6 +39,8 @@ let
>      ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
>  
>      meta = commonMeta;
> +
> +    passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };

No problem! I am working on tests itself now :)
