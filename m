From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop from nixos-unstable can't open links
Date: Fri, 23 Apr 2021 14:04:59 +0000
Message-ID: <120228.c825682652@nixpkgs.nixlore.dev>
In-Reply-To: <120228@nixpkgs.nixlore.dev>
References: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-825682652
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but not sure if it's the same. When I open links in XWayland element-desktop it fails with
```
JavaScript error: resource://gre/modules/XULStore.jsm, line 66: Error: Can't find profile directory.
```
and after a short while I get a popup
```
Firefox is already running, but is not responding. To use Firefox, you must first close the existing Firefox process, restart your device, or use a different profile.
```
On the other hand running element with wayland native flags seems to open links in the browser.

From firefox side something changed since my last update, because it is not "default browser" anymore, although I haven't changed it.
