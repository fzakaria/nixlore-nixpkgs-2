From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers: make email optional
Date: Thu, 05 Jan 2023 13:50:10 +0000
Message-ID: <209165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not giving an email address is fine as long as the maintainer is reachable through other means, such as GitHub or Matrix. On the other hand, an `@noreply.github.com`/`@users.noreply.github.com` email is useless.

This does not break https://search.nixos.org because we already treat email as optional.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209165
base-commit: 14b6cf7602c341e525a8fe17ac2349769376515e
