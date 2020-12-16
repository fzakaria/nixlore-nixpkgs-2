From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overridable VM options for idea-community (and other JetBrains projects)
Date: Wed, 16 Dec 2020 14:38:49 +0000
Message-ID: <107032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107032
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package hardcodes VM options such as maximum heap size. Normally one would modify the said vmoptions once his projects grow large enough for the Idea editor to start experiencing memory pressure. However in Nix this is much more difficult to do.

### Steps to reproduce

Install idea-community package. Examine /nix/store/...-idea-community-.../idea-community-.../bin/idea64.vmoptions and notice there is no way to for the user to modify this fixed setting. Could there be an optional package option that would trigger rewrite of the bin/*.vmoptions files with changed VM options? If not present the prepackaged upstream defaults would remain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107032
