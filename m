From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: unify TOML generation
Date: Mon, 08 Jun 2020 08:43:55 +0000
Message-ID: <89744.c640460268@nixpkgs.nixlore.dev>
In-Reply-To: <89744@nixpkgs.nixlore.dev>
References: <89744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89744#issuecomment-640460268
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM!
> 
> ```
> [matt@servnerr-3:~/src/nixpkgs]$ cat /nix/store/ifi9fh33m7ysxzdx0qfzhldi7ix3sdjb-config.toml
> [entryPoints]
>   [entryPoints.web]
>     address = ":80"
> 
> [global]
>   checkNewVersion = false
>   sendAnonymousUsage = false
> 
> [providers]
>   [providers.docker]
>     exposedByDefault = false
>   [providers.file]
>     filename = "/nix/store/c9v743dlz0x900y1rxf7g6ws3qbggdy2-config.toml"
> ```

This file should be the same, I haven't touched its generation. You are probably interested in the file provider - `/nix/store/c9v743dlz0x900y1rxf7g6ws3qbggdy2-config.toml` in your case
