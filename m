From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tilt: missing embedded assets
Date: Wed, 11 Oct 2023 10:57:09 +0000
Message-ID: <260411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260411
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cloud assets were deprecated in 0.33.6, see https://github.com/tilt-dev/tilt/pull/6214

Launching tilt now returns an error:

```
$ tilt up
Tilt started on http://127.0.0.1:10350/ (listening on 0.0.0.0)
v0.33.6, built 
Error: running in prod mode, but JS/CSS files are not available.
Please report this: https://github.com/tilt-dev/tilt/issues
```

I believe the assets need to be built with `make build-js` so they can be embedded.

### Notify maintainers

@anton-dessiatov 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-200.fc38.x86_64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/vscode/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260411
