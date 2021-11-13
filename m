From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sat, 13 Nov 2021 22:59:03 +0000
Message-ID: <145795.rc748774914@nixpkgs.nixlore.dev>
In-Reply-To: <145795.rc748774357@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev> <145795.rc748774357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#discussion_r748774914
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.4.nix b/pkgs/servers/etcd/3.4.nix
> @@ -26,6 +26,8 @@ buildGoModule rec {
>      install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };

What about other versions?

I can give a look at tests and update it too.
