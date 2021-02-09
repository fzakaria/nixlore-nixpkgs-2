From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp fourier plugin is not working
Date: Tue, 09 Feb 2021 18:15:19 +0000
Message-ID: <112545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112545
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm adding gimp like this in 20.09:

`(gimp-with-plugins.override { plugins = with gimpPlugins; [ fourier ]; })`

However the fourier plugin is not being recognized. It should add:
* Filters/Generic/Forward FFT
* Filters/Generic/Inverse FFT

But these filters are missing.

**Expected behavior**
FFT plugin should be recognized by gimp.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/112545
