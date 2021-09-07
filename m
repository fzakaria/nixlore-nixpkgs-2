From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picom fails to start
Date: Tue, 07 Sep 2021 08:26:11 +0000
Message-ID: <136969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136969
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Picom crashes on start.


### Steps To Reproduce

```
$ picom
[ 07/09/21 11:23:35.398 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.400 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.401 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.403 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.405 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.406 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.408 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.410 glx_has_extension ERROR ] Failed get GLX extension list.
[ 07/09/21 11:23:35.412 glx_init ERROR ] Root visual is not a GL visual.
[ 07/09/21 11:23:35.412 session_init FATAL ERROR ] Failed to initialize the backend
```

### Expected behavior

Picom is expected to start without crashing.


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - nixpkgs: `/etc/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: picom
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136969
