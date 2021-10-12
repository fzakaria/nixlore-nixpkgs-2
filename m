From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Tue, 12 Oct 2021 18:05:58 +0000
Message-ID: <141366.rc727376497@nixpkgs.nixlore.dev>
In-Reply-To: <141366.patch.44f6897efbbb@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev> <141366.patch.44f6897efbbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#discussion_r727376497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = false;
> +  installPhase = ''
> +    install -D $GOPATH/bin/cmd $out/libexec/docker/cli-plugins/docker-compose
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Docker CLI plugin to define and run multi-container applications with Docker";

```suggestion
    description = "Docker CLI plugin to define and run multi-container applications with Docker";
```
