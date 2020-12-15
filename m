From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.talloc does't build anymore
Date: Tue, 15 Dec 2020 07:50:04 +0000
Message-ID: <106953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106953
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Fails to build and points to this log in its build dir: https://gist.github.com/Atemu/7b54533e5ba0ffca1a93cc88624bc637

Broken since https://github.com/NixOS/nixpkgs/commit/7f4bc12f1369030a9512ef324ec42d5ed4ad2097. cc @raboof

**Additional context**
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/issues/106759

**Notify maintainers**

@symphorien (you fixed pkgsCross.wafHook and talloc before, this looks similar)
@lopsided98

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
GitHub: https://github.com/NixOS/nixpkgs/issues/106953
