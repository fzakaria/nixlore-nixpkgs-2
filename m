From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proper module system documentation
Date: Wed, 19 Oct 2022 09:17:29 +0000
Message-ID: <196729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196729
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The module system is scarcely documented, and only in the context of NixOS.

Goals:
- 
- Be truthful to the architecture (not part of NixOS)
- Make future docs work consistent and easier by using nixdoc

Plan:

- [ ] Phase 1 (as documented in the pad)
  - [ ] Move types documentation to `lib.types` nixdoc (+ render in Nixpkgs manual + redirect from NixOS)
  - [ ] Move options documentation to `lib.options` nixdoc (same)
  - [ ] Move modules documentation to `lib.modules` nixdoc (same)
- [ ] Phase 2
  - [ ] Fill gaps in library docs
  - [ ] Document types/concepts (taking info from "Context" part of https://github.com/NixOS/nixpkgs/issues/196729#issuecomment-3503259299 and/or other sources)
  - [ ] Write/improve introductions
  - [ ] Review usability of NixOS manual

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196729
