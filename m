From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-bin: CJK characters are displayed as rectangles
Date: Tue, 29 Dec 2020 10:55:24 +0000
Message-ID: <107874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107874
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Title.

European non-ascii characters like äåéëþüúíóöáßðfœø etc. work fine.

**Additional context**
Add any other context about the problem here.

Anki's binary distribution is a horrible mess, I don't know whether it's fixable.

Is there any Nix patching one should be aware of when looking into font issues with non-nix-built packages?

**Notify maintainers**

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
GitHub: https://github.com/NixOS/nixpkgs/issues/107874
