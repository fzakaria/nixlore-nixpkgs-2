From: "coventry" <coventry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox install from NixOS 20.03 ISO does not start X, in Virtualbox version 5.2.42
Date: Sat, 17 Oct 2020 21:12:45 +0000
Message-ID: <100879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100879
X-GitHub-Login: coventry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The "Graphical ISO image" on the [downloads page](https://nixos.org/download.html), when booted from an empty virtualbox in Virtualbox version 5.2.42 on an Ubuntu 18.04.4 host, does not start X. I get a console with advice to run `sudo systemctl start display-manager`. However, when I do that manually, nothing happens: there is no output, and I am returned to the console prompt.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Ubuntu 18.04.4 on the host (might not be necessary, but that is what I am running.)
2. Install `virtualbox-qt/bionic-updates,now 5.2.42-dfsg-0~ubuntu1.18.04.1 amd64`.
3. Download the [NixOS ISO image](https://channels.nixos.org/nixos-20.03/latest-nixos-plasma5-x86_64-linux.iso).
4. Create a new virtualbox, "insert" the ISO image into its virtual drive and boot it.
5. That will boot to a console as described above.

**Expected behavior**

I was expecting a Plasma Desktop interface, as described on the download page.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

It's a bit tricky to paste, because virtualbox guest-additions aren't working, but here is a screenshot.

![image](https://user-images.githubusercontent.com/70152/96353629-ee5d4f80-109b-11eb-9613-1efd1fd510a8.png)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100879
