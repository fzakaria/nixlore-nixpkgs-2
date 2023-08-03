From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Kasm Workspaces
Date: Thu, 03 Aug 2023 01:08:53 +0000
Message-ID: <246884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246884
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Kasm is a tool based on containers to allow access of virtual desktops in the browser.

Right now it can be easily "installed" using docker but it's really imperative for basically anything and right now it's basically only possible to use off the shelf containers. A potential for this in the NixOS world would be to package those environments using Nix and kinda using docker just to mount the nix store inside and then run a generated script inside.

This is going to be a lot of work. I might work on this later, just releasing this because often these kinds of issues over time tend to have suggestions about how to package components over time. For example this helped me package Cisco Packet Tracer and cockpit.

**Metadata**

* homepage URL: https://www.kasmweb.com/
* source URL: no source for the core, binaries accesible from https://www.kasmweb.com/docs/latest/install/single_server_install.html
* license: unfree
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246884
