From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emoji presentations not working in GTK applications
Date: Fri, 20 Nov 2020 19:44:01 +0000
Message-ID: <104410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104410
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GTK applications do not appear to render emojis at all.  Some render it as a blank space, some render with no width at all.  I have confirmed that font-fallback in general works, so it's an emoji specific issue.  On Ubuntu 18 the same applications will display the emoji

**To Reproduce**
Steps to reproduce the behavior:
1. Open any of Dino, Gajim, Evolution, gvim with GTK support.  Other GTK applications are likely to show the same behavior
2. Paste 🕹️ 🕹 anywhere input is accepted (e.g. a new e-mail in evolution)
3. Observe that only the second (text presentation) emoji appears, not the first.
4. To confirm that pasting both characters works in general, paste into any KDE application (e.g. kate)

**Expected behavior**
Both characters should appear

**Additional context**
I suspect pango because I think that's what GTK uses for font rendering, so I've tagged raskin.

**Notify maintainers**
@7c6f434c 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1758.3090c650411 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(aidenn): `""`
 - channels(root): `"nixos-20.09.1758.3090c650411"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104410
