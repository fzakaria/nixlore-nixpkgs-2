From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sun, 06 Mar 2022 18:29:57 +0000
Message-ID: <161538.rc820270022@nixpkgs.nixlore.dev>
In-Reply-To: <161538.rc820155110@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.rc820155110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820270022
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorSha256 = null;
> +
> +  postInstall = ''
> +    rm -f $out/bin/example
> +  '';
> +
> +  # check fails
> +  doCheck = false;

They fail in sandboxed environment, and require privileged access.
