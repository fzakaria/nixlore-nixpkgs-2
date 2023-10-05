From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Code server must be upgraded and drop dependency on Node.js 16
Date: Thu, 05 Oct 2023 13:24:13 +0000
Message-ID: <259181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259181
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, code-server (and openvscode-server) depends on Node.js 16 in nixpkgs, for the upcoming release of NixOS 23.11, this dependency must be dropped, and all upgrades must be performed to Node.js 18.

From what I see on https://github.com/coder/code-server — Node.js 18 is supported as an engine.

Otherwise, those programs are to be dropped.

Please pick up the pieces @offlinehacker @henkery @code-asher.

cc @figsoda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259181
