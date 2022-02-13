From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: 3.3.3 -> 3.4.9
Date: Sun, 13 Feb 2022 01:36:48 +0000
Message-ID: <159585.c1037653769@nixpkgs.nixlore.dev>
In-Reply-To: <159585@nixpkgs.nixlore.dev>
References: <159585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159585#issuecomment-1037653769
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well notejot 3.3.3 has a **REALLY** rare case that upstream does not tag their release according to their version in `meson.build` and AUR is following version from the git tag, and Fedora (and previously nixpkgs) is following the version from release notes. I assume this will never happen in future release so I am not interested in discussing which version is correct.

I will suggest if we go to 3.4.9, we remove those comments and set `rev = version;`.

Actually r-ryantm will not open such PR if updateScript is dropped and rev is not changed, but I mostly does **NOT** rely on r-ryantm to do updates... And this package will need human intervention on next bump because they now use `gnome.post_install()`.
