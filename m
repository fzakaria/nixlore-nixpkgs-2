From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Tue, 27 Oct 2020 03:25:52 +0000
Message-ID: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Searching for fonts matching a pattern has become incredibly slow; we're talking like, 20+seconds; as Emacs tries to match for fonts in real-time, it has rendered it effectively unusable (for example, `M-x describe-fontset RET RET`). Commits to fontconfig's `master` branch in late August, 2020 have greatly improved matters greatly.

Specifically, the commits by Matthias Clasen in August 2020: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commits/master/

Please include these performance fix commits as patches.


**Additional context**
The specific emacs behaviour occurs on my NixOS system, but not my Ubuntu + Nix system.
**Notify maintainers**
@vcunat 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fontconfig
# a list of nixos modules affected by the problem
module: fonts.fontconfig
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101813
