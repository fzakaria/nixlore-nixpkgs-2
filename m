From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbogit: init at v1.2.0
Date: Wed, 06 Jan 2021 20:25:08 +0000
Message-ID: <108599.rc552944632@nixpkgs.nixlore.dev>
In-Reply-To: <108599.patch.c6ff52406fb0@nixpkgs.nixlore.dev>
References: <108599@nixpkgs.nixlore.dev> <108599.patch.c6ff52406fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108599#discussion_r552944632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turbogit/default.nix b/pkgs/development/tools/turbogit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      turbogit (tug) is a cli tool built to help you deal with your day-to-day git work.
> +      turbogit enforces convention (e.g. The Conventional Commits) but tries to keep things simple and invisible for you.
> +      turbogit is your friend.
> +    '';
> +    homepage = "https://b4nst.github.io/turbogit";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.yusdacra ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

This is set by buildGoModule.
