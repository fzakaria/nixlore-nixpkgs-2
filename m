From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: budgie-desktop crashes when searching in budgie menu
Date: Tue, 25 Apr 2023 13:48:27 +0000
Message-ID: <228142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228142
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When typing something here:

https://user-images.githubusercontent.com/20080233/234295065-7378ed41-4a1f-402b-a1b9-5e83c4866e9b.png

The desktop crashes and you have to re-login (well it's Chinese in the screenshot but I hope you get the idea)

https://user-images.githubusercontent.com/20080233/234295442-7734af08-3d32-4672-a719-692655d21016.png

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open budgie menu
2. Type something
3. See crash

### Expected behavior

No crash.

### Screenshots

See above.

### Additional context

I don't see this issue before the GNOME 44 update. Probably another issue [caused by GLib 2.76](https://gitlab.gnome.org/GNOME/glib/-/merge_requests/2935) but I haven't go deep yet.

### Notify maintainers

@FedericoSchonborn

### Metadata

I am on https://github.com/NixOS/nixpkgs/commits/830de34f05ba01959cec62a6e47e91547b07fc66 right now, it's nixos-unstable with pull request https://github.com/NixOS/nixpkgs/pull/227526 picked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228142
