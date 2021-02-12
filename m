From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mastodon: set environment for mastodon-init-dirs
Date: Fri, 12 Feb 2021 16:26:59 +0000
Message-ID: <112917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112917
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



###### Motivation for this change

mastodon-init-dirs should have the same environment as the other services, as it also calls rake. Especially RAILS_ENV was missing.



###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112917
base-commit: a7e625d01774a42367251ff2a8425f5c11ff0af5
