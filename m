From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: thumbsup
Date: Tue, 27 Dec 2022 10:42:55 +0000
Message-ID: <207952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207952
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Thumbsup is a static web gallery generator written in NodeJS. It is just a small smart glue for HTML templates, graphics magic and ffmpeg.

**Metadata**

* homepage URL: https://thumbsup.github.io/
* source URL: https://github.com/thumbsup/thumbsup
* license: mit
* platforms: unix, linux, darwin (just about anything running Node and gm and ffmpeg)



I have already successfully packaged it in 707a5f23fd02e0a5f89c401dda5094f2f01c2908, but nixpkgs is moving too fast so I immediately got conflicts, so I would appreciate if someone more experienced in nixpkgs+node could do it. The process was otherwise simple, no manual tweaks were required.

I would very much appreciate if you could package it for both master and 22.11 release (it worked in 21.11 already, so there shouldn't be any problems).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207952
