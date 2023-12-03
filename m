From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 03 Dec 2023 12:58:59 +0000
Message-ID: <244941.c1837473327@nixpkgs.nixlore.dev>
In-Reply-To: <244941@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#issuecomment-1837473327
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that the hardening commit broke my SQLite-based installation upon upgrading to NixOS-23.11. Specially, it appears that the daemon is no longer able to open the database. Unfortunately I do not have time to investigate at the moment so I have reverted locally. I might suggest that upstream do the same to prevent others being put in this situation.
