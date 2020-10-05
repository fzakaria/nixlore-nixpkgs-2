From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: can't login after suspend/resume
Date: Mon, 05 Oct 2020 22:06:02 +0000
Message-ID: <99668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99668
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using nixos-unstable channel, I can't log back into my pantheon session after a suspend/resume.
I can reproduce this on 3 laptops.

**To Reproduce**

Define pantheon as the default desktop manager, don't enable lightdm or sddm (it's implied by pantheon)
`services.xserver.desktopManager.pantheon.enable = true;`

Log in your session, suspend computer and resume. On the login screen, when you type your password you get an error "Unable to Log In, starting the session has failed" with details "Session returned error code 1"

**Expected behavior**

User log back into their session

**Screenshots**

Can't take a picture because I can't log back.

**Notify maintainers**
@worldofpeace 

**Metadata**

- system: `"x86_64-linux"`
- host os: `Linux 5.4.67, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.7`
- channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99668
