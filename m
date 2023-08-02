From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana-agent: ships without web ui
Date: Wed, 02 Aug 2023 09:08:37 +0000
Message-ID: <246742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246742
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I started grafana-agent in flow mode, and tried to access the http API at http://localhost:12345.

Unfortunately, instead of providing a web interface to debug the current list of components, I get a "404 page not found".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run grafana-agent in flow mode.
2. Access port 12345 via HTTP

### Expected behavior
I'd expect grafana-agent to ship with the web interface.

### Screenshots
-

### Additional context
-

### Notify maintainers
@emilylange @flokli 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246742
