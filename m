From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sat, 02 Dec 2023 16:25:05 +0000
Message-ID: <89769.c1837195243@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-1837195243
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this does not seem to ever get fixed - should we start relying on tricks like these in buildFHSEnvs ? https://github.com/nix-community/nix-environments/pull/54/files
and treat this as proper solution rather than a temporary hotfix?
