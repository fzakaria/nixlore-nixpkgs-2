From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio{,-plugins}: move to by-name
Date: Sun, 13 Dec 2026 11:50:13 +0000
Message-ID: <601677.c7671660698@nixpkgs.nixlore.dev>
In-Reply-To: <601677@nixpkgs.nixlore.dev>
References: <601677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601677#issuecomment-7671660698
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but why introduce a stub package?
Can't we just do the custom stuff inside `pkgs/by-name/ob/obs-studio/plugins`?

---

Also, who is considered to be the maintainer of these packages by the merge bot? Only the people/teams listed in the outer `package.nix`?
