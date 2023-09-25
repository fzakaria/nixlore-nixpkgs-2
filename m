From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Advanced options
Date: Mon, 25 Sep 2023 17:52:01 +0000
Message-ID: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Add a new optional attribute to `mkOption` called `advanced`, which indicates options that are not needed in a typical configuration.

**Context**

Simple is good, but real life gets a vote. As modules gain users, their needs need to be met, and every now and then, that means adding options to cover their use cases peculiarities.
However, large numbers of options make the documentation harder to navigate. While a new module's options are often understood at a glance, the same can not be said for a module with 30 options.
In such cases, and even at a smaller scale, it would be helpful to provide hints which options are relevant to most users, as opposed to which ones only exist to support rather specific use cases, or which are consumed mostly by other modules rather than user configuration.

**Implementation**

- Add the advanced flag to `mkOption`. Options are not `advanced` by default.

**Future work**

- Highlight non-advanced options in NixOS search
- Bias the NixOS search to prefer non-advanced options (to a small degree)
- Add a marker to advanced options in generated markdown docs

**Maintainers**

@infinisil @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257300
