From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: directus
Date: Mon, 02 Oct 2023 10:02:23 +0000
Message-ID: <258557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258557
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

> The Modern Data Stack 🐰 — Directus is an instant REST+GraphQL API and intuitive no-code data collaboration app for any SQL database. 

It's a web-app that wraps a database. Makes it really easy to have users enter data in a DB, in a much finer way than using something like phpadmin. Supports fine-grained roles, webhooks, etc.

## Metadata

* homepage URL: https://directus.io
* source URL: https://github.com/directus/directus/
* license: Business Source License 1.1
* platforms: linux (It's Node, it should run on darwin too)

## Current work

I already made a (bad) package and a (good) module. I just need help on the packaging. Maybe it's very simple to add it to the node-packages collection, but `buildNpmPackage` doesn't handle the building because it uses [`pnpm --recursive`](https://github.com/directus/directus/blob/main/package.json) to build its monorepo.

### package

https://framagit.org/ppom/nixos/-/tree/main/pkgs/directus

### module

https://framagit.org/ppom/nixos/-/tree/main/modules/common/directus/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258557
