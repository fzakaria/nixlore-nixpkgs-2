From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Sun, 20 Feb 2022 19:30:43 +0000
Message-ID: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
An attempt at an initial implementation of nixos RFC 89 (https://github.com/NixOS/rfcs/blob/master/rfcs/0089-collect-non-source-package-meta.md)

This is heavily based on patterns used by the `meta.licenses` infrastructure, so may appear overengineered for its initial level of use. I felt it was more important to follow existing patterns than go for simplicity and risk the two features evolving differently.

Initially I've only added the four source types mentioned in the RFC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161098
base-commit: 0d69284bafff37ee9bb8dc75be69f84fb8684920
