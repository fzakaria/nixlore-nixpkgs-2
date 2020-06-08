From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: unify TOML generation
Date: Mon, 08 Jun 2020 03:04:16 +0000
Message-ID: <89744.r425891991@nixpkgs.nixlore.dev>
In-Reply-To: <89744@nixpkgs.nixlore.dev>
References: <89744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89744#pullrequestreview-425891991
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

```
[matt@servnerr-3:~/src/nixpkgs]$ cat /nix/store/ifi9fh33m7ysxzdx0qfzhldi7ix3sdjb-config.toml
[entryPoints]
  [entryPoints.web]
    address = ":80"

[global]
  checkNewVersion = false
  sendAnonymousUsage = false

[providers]
  [providers.docker]
    exposedByDefault = false
  [providers.file]
    filename = "/nix/store/c9v743dlz0x900y1rxf7g6ws3qbggdy2-config.toml"
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
