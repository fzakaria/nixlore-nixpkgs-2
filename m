From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package request: olaris-server
Date: Thu, 25 Feb 2021 01:30:24 +0000
Message-ID: <114305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114305
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

https://gitlab.com/olaris/olaris-server
https://gitlab.com/olaris/olaris-react

Olaris is an open-source, community driven, media manager and transcoding server. The main interface is the olaris-react project although in due time we hope to support multiple clients / applications.

It looks like `olaris-react` can be built and then the `build` dir can be copied into `olaris-server` and then olaris server bundles in the static resources. Hopefully this means that one package can be built to handle react, and the other can just use `buildGoModule` nicely.

**Metadata**

* homepage URL: https://gitlab.com/olaris/olaris-server
* source URL: https://gitlab.com/olaris/olaris-server
* license: gpl3
* platforms:  linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114305
