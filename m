From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tarball: k3s' version is empty
Date: Sat, 26 Dec 2020 11:48:04 +0000
Message-ID: <107624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
```
wget -qO- https://channels.nixos.org/nixos-unstable/packages.json.br | brotli -d | jq .packages.k3s
```
**Additional context**
Add any other context about the problem here.

https://github.com/repology/repology-rules/issues/413

I thought it may be caused by the '+' in  the version string but removing that suffix didn't help.

**Notify maintainers**

@euank

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107624
