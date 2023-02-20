From: "jradxl" <jradxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: VirtualBox Guest Additions 7.0.6
Date: Mon, 20 Feb 2023 20:58:59 +0000
Message-ID: <217358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217358
X-GitHub-Login: jradxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing the latest stable NixOs into Virtualbox as a Guest, I find that the default Guest Additions version provided by Nixpkgs is 6.1.40, which does in fact work but now old.

Surely there should be the Nix equivalent of mounting the Guest Additions CD and running VBoxLinuxAdditions.run

Such as shown in this Gist
https://gist.github.com/cleverca22/85f6d2cd680139f7c6c8b6c2844cb132

But this is out of date and I am not skilled enough to revise it.
Can nixpkgs incorporate a generic way for a new user to NixOs bring the Guest Additions to the version of VBox in use?

Or is there some other method?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217358
