From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tformula: init at 0.3.1
Date: Sun, 13 Dec 2026 09:14:23 +0000
Message-ID: <601755.patch.9b3056e499de@nixpkgs.nixlore.dev>
In-Reply-To: <601755@nixpkgs.nixlore.dev>
References: <601755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601755/commits/9b3056e499dea5a0485b8ba5109f159dd72e3815
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use native sharp & libvips.
- Skip two tests using watchers because `fs.watch` not work in build
  sandbox

Assisted-by: gpt-6-luna
---
[nixlore: this commit changes 56340 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/9b3056e499dea5a0485b8ba5109f159dd72e3815.patch
