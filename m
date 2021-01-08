From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Fri, 08 Jan 2021 09:53:42 +0000
Message-ID: <108738.rc553846419@nixpkgs.nixlore.dev>
In-Reply-To: <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r553846419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    longDescription = ''
> +      Ajour is a World of Warcraft addon manager written in Rust with a
> +      strong focus on performance and simplicity. The project is
> +      completely advertisement free, privacy respecting and open source.
> +    '';
> +    homepage = "https://github.com/casperstorm/ajour";
> +    changelog = "https://github.com/casperstorm/ajour/blob/master/CHANGELOG.md";
> +    licenses = license.mit;

```suggestion
    license = license.mit;
```
