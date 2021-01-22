From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus: webdav share not mounted via point-and-click
Date: Fri, 22 Jan 2021 12:54:30 +0000
Message-ID: <110477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110477
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have recently setup a webdav share on a device present on the internal network.
On my NixOS computer, it shows up in Nautilus under "Other Locations" tab and when I click on it I receive the error: "Unable to access location HTTP error: Could not connect: Connection refused"

I can confirm that there is nothing wrong server-side. Nautilus mounts it successfully in Ubuntu 20.04 and 20.10.
I can also mount it under NixOS using the address: dav://192.168.200.214/ or dav://gnubee.local/

**To Reproduce**
Steps to reproduce the behavior:
1. Use gnome DE
2. Open Nautilus (Files)
3. Go to "Other Locations"
4. Click on a Webdav share

**Expected behavior**
The webdav share should be mounted and the user would be able to browse files.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

cc @hedning @jtojnar @worldofpeace

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

` - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 21.03.git.5137dfd653cM (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110477
