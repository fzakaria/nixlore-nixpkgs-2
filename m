From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mouse support in nixos/test-driver
Date: Fri, 21 Jan 2022 16:06:42 +0000
Message-ID: <156067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156067
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there is no good way to simulate mouse clicks in the NixOS test driver. Would be nice to have at least the following methods:

| Proposed name | Intended function | 
| --- | --- |
| Machine.move_mouse(x, y)  | Move the mouse to coordinates |
| Machine.click_mouse(buttons) | 
| Machine.click_text(str) | Use tesseract to identify text, for buttons and such |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156067
