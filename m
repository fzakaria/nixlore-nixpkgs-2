From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Mon, 01 Apr 2024 15:10:38 +0000
Message-ID: <230394.rc1546429530@nixpkgs.nixlore.dev>
In-Reply-To: <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev> <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1546429530
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --replace-fail  '$THIS_DIR/rtg.cfg' '$HOME/.config/rtg-tools/rtg.cfg'  \
> +      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/openjdk/bin/java"'
> +
> +    sed -i '/USER_JAVA_OPTS=$RTG_JAVA_OPTS/a mkdir -p $HOME/.config/rtg-tools'  installer/rtg
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/RealTimeGenomics/rtg-tools/";

```suggestion
    homepage = "https://github.com/RealTimeGenomics/rtg-tools";
```
