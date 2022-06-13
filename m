From: "rgo3" <rgo3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-buildx does not display correct version information
Date: Mon, 13 Jun 2022 16:16:18 +0000
Message-ID: <177540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177540
X-GitHub-Login: rgo3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `docker buildx version` the version displayed ist `0.0.0+unknown` because the correct version is not set at build-time via `ldflags`.

### Steps To Reproduce
1. Run `docker buildx version`

### Expected behavior
```
[nix-shell:~]$ docker buildx version
github.com/docker/buildx v0.8.2-docker <commit-hash>
```
### Additional context
The version can probably be set in a similar way as with the docker-compose package.

### Notify maintainers
@bobrik @r-ryantm

### Metadata
```
❯ nix-shell -p docker-buildx
[nix-shell:~]$ docker buildx version
github.com/docker/buildx 0.0.0+unknown
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177540
