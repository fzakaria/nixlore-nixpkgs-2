From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: not able to make calls
Date: Wed, 16 Sep 2020 07:37:09 +0000
Message-ID: <98082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98082
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am not able to place phone or video calls via signal-desktop.
There is an [open issue in the signal-desktop repo](https://github.com/signalapp/Signal-Desktop/issues/4484), but I think it has to do with NixOS.

**To Reproduce**
1. Install signal-desktop
2. Click on phone or video call button
3. Nothing happens

**Expected behavior**
The application starts the call.

**Additional context**
Here a screenshot of the debug log, taken from the above mentioned issue
![92335568-5893d500-f098-11ea-958d-20998965a24a](https://user-images.githubusercontent.com/62380378/93306408-5693e980-f7ef-11ea-85ed-fe0938529005.png)


**Notify maintainers**
@ixmatus @primeos @equirosa

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2913.4bd1938e03e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2913.4bd1938e03e, nixos-hardware, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: signal-desktop
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98082
