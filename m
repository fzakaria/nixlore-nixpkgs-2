From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyupgrade: 3.3.1 -> 3.3.2
Date: Mon, 01 May 2023 08:35:46 +0000
Message-ID: <228718.c1529484961@nixpkgs.nixlore.dev>
In-Reply-To: <228718@nixpkgs.nixlore.dev>
References: <228718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228718#issuecomment-1529484961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes for some failures:

- https://github.com/NixOS/nixpkgs/pull/229252
- https://github.com/NixOS/nixpkgs/pull/229152
- https://github.com/NixOS/nixpkgs/pull/229268


Most failures are related to missing support for SQLAlchemy > 2 and Python 3.11.
