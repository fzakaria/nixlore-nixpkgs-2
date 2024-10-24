From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Thu, 24 Oct 2024 23:14:46 +0000
Message-ID: <249152.c2436499412@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-2436499412
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got the same problem for the Vivaldi browser. When i force it on Vulkan it looks to work for a little bit then fails back to software

Same here, with brave, on unstable, even if I get HWA working, it turns unbelievably sluggish after a while. In Wayland it doesn't, but I have to force it through XWayland or it will render without HWA from the beginning. Even then, the performance is not great, can become sluggish or unresponsive, but not as bad as when I run it through x11 natively.

For me, pinning brave to latest stable version (24.05) works to turn on HWA, both in X11 and Wayland, and performance does not degrade after a while. It's actually what I am doing while I see if this issue gets resolved.

Whatever is wrong, it is because of some change introduced in the unstable nixpkgs. Don't know if due to an upstream change or the way is being packaged has changed since then.
