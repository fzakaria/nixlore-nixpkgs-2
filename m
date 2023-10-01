From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 08:26:10 +0000
Message-ID: <255688.r1651860417@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#pullrequestreview-1651860417
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't seem to be in `pkgs/top-level/all-packages` and so people can't actually use it. You could add it there, but another approach that was recently introduce is moving it to `pkgs/by-name`.

`mkdir -p pkgs/by-name/yu/yunfaavatar; mv pkgs/applications/misc/yunfaavatar/default.nix pkgs/by-name/yu/yunfaavatar/package.nix`

When you've done that, you might wanna `git commit --amend` your changes instead of making a new commit.

Good luck!
