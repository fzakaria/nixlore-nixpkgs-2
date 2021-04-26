From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "minecraft-launcher: 2.2.1441 -> 2.2.741"
Date: Mon, 26 Apr 2021 20:35:05 +0000
Message-ID: <120779.c827129563@nixpkgs.nixlore.dev>
In-Reply-To: <120779@nixpkgs.nixlore.dev>
References: <120779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120779#issuecomment-827129563
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Order of events: (unless I am missing something)

- https://github.com/NixOS/nixpkgs/pull/114134 (`minecraft: 2.2.1441 → 2.2.1867`) is merged.
- https://github.com/NixOS/nixpkgs/pull/114765 (`Revert "minecraft: 2.2.1441 → 2.2.1867"`) is merged because of https://github.com/NixOS/nixpkgs/issues/114732.
- https://github.com/NixOS/nixpkgs/pull/120232 (`minecraft-launcher: 2.2.1441 -> 2.2.741`) is merged.
- This PR is born.
