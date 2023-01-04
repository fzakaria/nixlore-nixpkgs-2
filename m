From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spyglass - personal search engine in Rust
Date: Wed, 04 Jan 2023 05:36:40 +0000
Message-ID: <208977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208977
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A personal search engine, crawl & index websites/files you want with a simple set of rules 

The main issue with this package is that it has requires Rust's `wasm32-wasi` and `wasm32-unknown-unknown` targets, which are AFAIK currently not available on nixpkgs. One option would be to extract the relevant files from the Debian release. 

**Metadata**

* homepage URL:https://github.com/a5huynh/spyglass
* source URL:https://github.com/a5huynh/spyglass
* license: mit
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208977
