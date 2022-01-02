From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost_6: init at 6.2.1, revert mattermost to 5.37.6
Date: Sun, 02 Jan 2022 03:04:48 +0000
Message-ID: <153141.c1003656106@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141#issuecomment-1003656106
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 If someone was using master nixpkgs, then yes. At the same time, it's called unstable for a reason.

re: mattermost-lts and mattermost-latest... I was following Postgres' package naming. postgresql_13, for instance, and postgresql for the "reasonable default." People are already using pkgs.mattermost. If anything, pkgs.mattermost_5 could be an alias.
