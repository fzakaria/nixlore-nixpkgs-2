From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 01:40:30 +0000
Message-ID: <256884.rc1335302000@nixpkgs.nixlore.dev>
In-Reply-To: <256884.r1641201861@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.r1641201861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1335302000
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    install -m 0644 -t "$out/share/man/man1" ./share/man/*.1.man
> +    install -m 0644 -t "$out/share/man/man5" ./share/man/*.5.man
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = " just, a generic build tool ";

```suggestion
    description = "a generic build tool";
```
