From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Bitmagnet
Date: Fri, 06 Oct 2023 00:42:11 +0000
Message-ID: <259283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259283
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A self-hosted BitTorrent indexer, DHT crawler, content classifier and torrent search engine with web UI, GraphQL API and Servarr stack integration.

The DHT crawler is bitmagnet’s killer feature that (currently) makes it unique. … DHT’s lesser known feature is that it allows you to crawl the info hashes it knows about. This is how bitmagnet’s DHT crawler works works - it crawls the DHT network, requesting metadata about each info hash it discovers. It then further enriches this metadata by attempting to classify it and associate it with known pieces of content, such as movies and TV shows. It then allows you to search everything it has indexed.

This means that bitmagnet is not reliant on any external trackers or torrent indexers. It’s a self-contained, self-hosted torrent indexer, connected via DHT to a global network of peers and constantly discovering new content.

**Metadata**

* homepage URL:  https://bitmagnet.io/
* source URL:  https://github.com/bitmagnet-io/bitmagnet
* license: mit
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259283
