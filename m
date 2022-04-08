From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: depreciate python3.guestfs in favour of libguestfs python bindings (which are currently not built)
Date: Fri, 08 Apr 2022 12:44:51 +0000
Message-ID: <167865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167865
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

(note: I have added the bug report here, as it didn't seem to fit any of the other categories. Please move it to the right categery if that is a better fit).

The current package version of the `guestfs` Python package is 1.40.2 (although nixpkgs ships 1.40.1) and it doesn't seem to be actively updated anymore. Other distributions, such as Fedora, seem to instead use the Python bindings shipped in the default `libguestfs` source. These bindings are currently not built in nixpkgs.

This would possibly affect `diffoscope` which is (as far as I can see) the only package in nixpkgs that is currently using the Python bindings.

### Steps To Reproduce
Steps to reproduce the behavior:
1. none

### Expected behavior

None

### Screenshots

none

### Additional context

None

### Notify maintainers

@grahamc @offlinehacker

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167865
