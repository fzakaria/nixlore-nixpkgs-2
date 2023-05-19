From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fiano: init at 1.2.0
Date: Fri, 19 May 2023 05:40:44 +0000
Message-ID: <232715.rc1198565144@nixpkgs.nixlore.dev>
In-Reply-To: <232715.rc1198547371@nixpkgs.nixlore.dev>
References: <232715@nixpkgs.nixlore.dev> <232715.rc1198547371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232715#discussion_r1198565144
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fiano/default.nix b/pkgs/tools/misc/fiano/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "cmds/utk"
> +  ];
> +
> +  vendorSha256 = "sha256-00ZSAVEmk2pNjv6fo++gnpIheK8lo4AVWf+ghXappnI=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {

added
