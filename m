From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: add support for account expiry
Date: Sun, 27 Aug 2023 17:15:20 +0000
Message-ID: <246772.c1694718155@nixpkgs.nixlore.dev>
In-Reply-To: <246772@nixpkgs.nixlore.dev>
References: <246772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246772#issuecomment-1694718155
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should fail on all targets, since it has something to do with the use of miniperl when cross-compiling. Personally, I have observed the failure on armv5tel, armv6l and armv7l.
