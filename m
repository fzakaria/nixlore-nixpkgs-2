From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Sat, 19 Mar 2022 09:32:20 +0000
Message-ID: <164697.rc830463129@nixpkgs.nixlore.dev>
In-Reply-To: <164697.rc830070468@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.rc830070468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r830463129
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/darwin.nix b/pkgs/development/web/postman/darwin.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cat > $out/bin/${pname} << EOF
> +    #!${stdenvNoCC.shell}
> +    open -na $out/Applications/${appName} --args "$@"
> +    EOF
> +    chmod +x $out/bin/${pname}
> +    runHook postInstall
> +  '';
> +}

Thanks good catch.
