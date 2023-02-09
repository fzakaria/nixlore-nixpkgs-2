From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't add a ExecStartPre to onlyoffice systemd service
Date: Thu, 09 Feb 2023 00:00:19 +0000
Message-ID: <215405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215405
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to change a configuration variable to onlyoffice.
Currently, the NixOS module adapts on the fly in `ExecStartPre` the upstream configuration with a `jq` call.
I'd like to make my own adaptation.
For now it's not possible due to ExecStartPre being not declared as a list, but as a direct value.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215405
