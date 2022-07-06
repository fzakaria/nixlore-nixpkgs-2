From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.20.0 -> 1.21.0
Date: Wed, 06 Jul 2022 17:59:02 +0000
Message-ID: <180168.c1176517801@nixpkgs.nixlore.dev>
In-Reply-To: <180168@nixpkgs.nixlore.dev>
References: <180168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180168#issuecomment-1176517801
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small nitpick: use `git mv` to keep the patch history trough the file rename instead of `git rm` and `git add`?

That's not how git works.  Git stores directory structure at each commit, and detects renames dynamically by looking for similar files.  There's no actual rename tracking, and there's no difference between `mv` and `rm`/`add`.
