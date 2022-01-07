From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Fri, 07 Jan 2022 09:33:15 +0000
Message-ID: <153788.rc780132720@nixpkgs.nixlore.dev>
In-Reply-To: <153788.rc779984061@nixpkgs.nixlore.dev>
References: <153788@nixpkgs.nixlore.dev> <153788.rc779984061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153788#discussion_r780132720
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -0,0 +1,76 @@
> [...]
> +    doCheck = true;
> +
> +    src = etcdSrc;
> +    modRoot = "./server";
> +
> +    postInstall = ''
> +      mv $out/bin/server $out/bin/etcd
> +    '';

Updated 👍
