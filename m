From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.fsspec: 2022.10.0 -> 2023.1.0, python310Packages.gcsfs: 2022.10.0 -> 2023.1.0
Date: Mon, 01 May 2023 11:29:49 +0000
Message-ID: <221132.c1529605871@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132#issuecomment-1529605871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes of some failures:

- https://github.com/NixOS/nixpkgs/pull/229254
- https://github.com/NixOS/nixpkgs/pull/229426


Most failures are related to missing support for SQLAlchemy > 2 and Python 3.11.
