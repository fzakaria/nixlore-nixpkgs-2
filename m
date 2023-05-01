From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.openapi-core: 0.17.0 -> 0.17.1, python310Packages.openapi-schema-validator: 0.4.3 -> 0.4.4, python310Packages.openapi-spec-validator: 0.5.5 -> 0.5.6
Date: Mon, 01 May 2023 08:37:04 +0000
Message-ID: <228699.c1529485529@nixpkgs.nixlore.dev>
In-Reply-To: <228699@nixpkgs.nixlore.dev>
References: <228699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228699#issuecomment-1529485529
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes for some failures:

- https://github.com/NixOS/nixpkgs/pull/229252
- https://github.com/NixOS/nixpkgs/pull/229152
- https://github.com/NixOS/nixpkgs/pull/229327
- https://github.com/NixOS/nixpkgs/pull/229521

Most failures are related to missing support for SQLAlchemy > 2 and Python 3.11.
