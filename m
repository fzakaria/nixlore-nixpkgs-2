From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Sat, 08 Apr 2023 14:58:53 +0000
Message-ID: <225175.rc1161122097@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1160967856@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1160967856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1161122097
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -vp  $out/opt $out/bin $out/share/{icons,applications}
> +    cp -r deps/${pname}/dist/linux-unpacked/* $out/opt/
> +    ln -s $out/opt/${pname} $out/bin/
> +    #cp -r sleek $out/bin/
> +    #cp -r chrome* icudtl.dat LICENSE* locales resources* snapshot_blob.bin v* $out/share/
> +    #cp -r lib* swiftshader $out/lib/

oops, left the comment
