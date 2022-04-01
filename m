From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib package directory needs to have dbus uuid
Date: Fri, 01 Apr 2022 01:44:21 +0000
Message-ID: <166741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166741
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For some reason, many programs look for the dbus uuid in the glib package directory. However, it is never there.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.pantheon`
2. `io.elementary.wingpanel`
3. Look at the command-line output.

### Expected behavior
I expected dbus to work without configuration.

### Screenshots
N/A

### Additional context
I have a NoVNC server running, feel free to use [the NoVNC server](https://vnc-gnome.9pfs.repl.co/vnc.html) to get more information.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
runner@7aede57d0f27:~/vnc-gnome$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-1021-gcp, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(runner): `"nixpkgs, nixpkgs-stable-21_11-21.11.tar.gz, nixpkgs-unstable"`
 - nixpkgs: `/home/runner/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166741
