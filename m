From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 18:36:04 +0000
Message-ID: <255574.rc1328128647@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328041816@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328041816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328128647
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/arrpc/default.nix b/pkgs/applications/networking/instant-messengers/arrpc/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuildPhase
> +    mkdir -p $out/bin
> +
> +    cat <<-EOF > $out/bin/arrpc
> +      #!${runtimeShell}
> +      ${nodejs}/bin/node $out/lib/node_modules/arrpc/src
> +    EOF

Okay. In that case, I will keep the patch and the current version.
