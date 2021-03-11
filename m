From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave and Wayland
Date: Thu, 11 Mar 2021 15:49:21 +0000
Message-ID: <115956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115956
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to run Brave as a native Wayland app with working screensharing on Sway. As I already had set up Chromium a while ago to do the same I kind of knew what to do already. I prepared two changes which I am running right now and which seem to work:

* 185218ce8ef1ea39a34de49405ee215732c6f552 adds the Pipewire client library to the package to make Wayland screensharing work. There are continuous error outputs on the console while sharing the screen but it seems to work fine.
* b5eec621761fa8935c9dcf596d3c631cfddead78 adds a way to let the user supply command line arguments via a config file. This is how Arch has it set up. The Nix Chromium build makes this possible via a more elaborate Chromium package.

Since maintaining user modified Nix packages is very annoying and I am too stupid to inject the Pipewire depedency via an overlay, I open this issue so we can maybe get these changes Nix-upstream and use this as a place to track the progress of making Brave in NixOS run well in Wayland.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115956
