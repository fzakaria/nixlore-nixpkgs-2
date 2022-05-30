From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: support nix2container format
Date: Mon, 30 May 2022 15:21:56 +0000
Message-ID: <175486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175486
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[nix2container](https://github.com/nlewo/nix2container/) uses a custom format to represent images, similar to what `streamLayeredImage` does internally, and it goes a step further by integrating this format into container tooling (custom skopeo plugin) to further optimize loading and uploading.

Let's support this format in `dockerTools`!

`streamLayeredImage` was introduced in https://github.com/NixOS/nixpkgs/pull/91084

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175486
