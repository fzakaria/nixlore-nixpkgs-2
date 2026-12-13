From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 2.4.0 -> 2.5.2
Date: Sun, 13 Dec 2026 04:53:07 +0000
Message-ID: <601109.r6317889940@nixpkgs.nixlore.dev>
In-Reply-To: <601109@nixpkgs.nixlore.dev>
References: <601109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601109#pullrequestreview-6317889940
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```bash
  nix-build -A fdupes https://github.com/r-ryantm/nixpkgs/archive/2d8de5e287e548af47f3e0df3ae2b7ea68751a59.tar.gz
  ````
- The binary runs.
  ```bash
  ./result/bin/fdupes
  ```
https://github.com/user-attachments/assets/c4287ca3-0fde-4404-abed-ceacece49d79

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
