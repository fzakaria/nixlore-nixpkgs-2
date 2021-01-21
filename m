From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: init at 1.43.2
Date: Thu, 21 Jan 2021 16:32:29 +0000
Message-ID: <110339.rc562022598@nixpkgs.nixlore.dev>
In-Reply-To: <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
References: <110339@nixpkgs.nixlore.dev> <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110339#discussion_r562022598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A client that provides a simple interface that automates access to the JFrog products";
> +    homepage = "https://github.com/jfrog/jfrog-cli";
> +    license = licenses.asl20;
> +    maintainers = [ teams.deshaw.members ];
> +    platforms = platforms.all;

```suggestion
```

Set by buildGoModule.
