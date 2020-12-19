From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom screen sharing on Gnome wayland
Date: Sat, 19 Dec 2020 23:56:28 +0000
Message-ID: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zoom has a static OS detection based on /etc/os-release, and a hard-coded list of OS that support screen sharing under Gnome/Wayland. If I copy a Debian-based os-release into /etc, screen sharing works (it's slower than on x11, because it is based on taking screenshots every couple of seconds, but it is functional), while with the standard NixOS os-release it will crap out with an error message.

The solution can either be to give zoom a fake os-release file, or to coordinate with zoom upstream to add NixOS to the list of supported OSs.

More details (picture of error message and some work arounds for a similar issue on Debian unstable) here: https://www.guyrutenberg.com/2020/06/22/fixing-zoom-screen-sharing-on-debian-unstable/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107233
