From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildah: fails to create containers since the switch to `netavark` network stack
Date: Thu, 26 Jan 2023 07:24:58 +0000
Message-ID: <212728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212728
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
buildah fails to find binaries required for the `netavark` network stack.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ensure `virtualisation.podman.enable` is set
2. `$ buildah from alpine:edge`
3. ``Error: could not find "netavark" in one of [/usr/local/libexec/podman /usr/local/lib/podman /usr/libexec/podman /usr/lib/podman].  To resolve this error, set the helper_binaries_dir key in the `[engine]` section of containers.conf to the directory containing your helper binaries.``

### Additional context
https://github.com/NixOS/nixpkgs/pull/199965

### Notify maintainers
@zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212728
