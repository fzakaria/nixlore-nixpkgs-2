From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova: init at 3.6.2
Date: Tue, 18 Apr 2023 14:27:56 +0000
Message-ID: <226840.rc1170126404@nixpkgs.nixlore.dev>
In-Reply-To: <226840@nixpkgs.nixlore.dev>
References: <226840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226840#discussion_r1170126404
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nova-bin/default.nix b/pkgs/applications/networking/cluster/nova-bin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    longDescription = "Nova scans your cluster for installed Helm charts, then cross-checks them against all known Helm repositories. If it finds an updated version of the chart you're using, or notices your current version is deprecated, it will let you know.";
> +    homepage = "https://nova.docs.fairwinds.com/";
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    license = licenses.asl20;
> +    maintainers = [ "QJOLY <github@thoughtless.eu>" ];

```suggestion
    maintainers = with maintainers; [ qjoly ];
```
