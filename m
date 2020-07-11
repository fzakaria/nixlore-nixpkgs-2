From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Sat, 11 Jul 2020 13:16:03 +0000
Message-ID: <89433.rc453194086@nixpkgs.nixlore.dev>
In-Reply-To: <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r453194086
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      Use rbenv to pick a Ruby version for your application and guarantee that your development environment matches production.
> +      Put rbenv to work with Bundler for painless Ruby upgrades and bulletproof deployments.
> +    '';
> +    homepage = "https://github.com/rbenv/rbenv";
> +    license = "MIT";
> +    maintainers = with lib.maintainers; [ fzakaria ];
> +    platforms = lib.platforms.all;

```suggestion
    license = license.mit;
    maintainers = with maintainers; [ fzakaria ];
    platforms = platforms.all;
```
