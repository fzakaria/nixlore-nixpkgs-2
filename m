From: "mikix" <mikix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deja-dup: Deja Dup's Google support will break in September 2022 for versions < 43.3
Date: Fri, 20 May 2022 15:05:23 +0000
Message-ID: <173780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173780
X-GitHub-Login: mikix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I'm the upstream maintainer of Deja Dup. Google will be removing a particular oauth workflow that Deja Dup uses in September.

This means that any new authentications for users trying to connect Deja Dup to their Google account will fail after that date (existing users that have already authenticated themselves will continue to work).

If possible, updating to 43.3 will fix this. But for older releases (Nix 21.05 and 21.11 are on 42.7 at time of writing, I believe), I recommend a backported patch.

Here's a wiki page for more information about the issue, including backported patches for older versions: https://wiki.gnome.org/Apps/DejaDup/GoogleAuthChange2022

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173780
