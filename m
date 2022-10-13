From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Thu, 13 Oct 2022 09:10:31 +0000
Message-ID: <195197.c1277287869@nixpkgs.nixlore.dev>
In-Reply-To: <195197@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#issuecomment-1277287869
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding fixDarwinDylibNames seems to work. However, adding `libredirect` to `checkInputs` does nothing. Adding `DYLD_INSERT_LIBRARIES` makes all files fail with 'permission denied'. Doing nothing works since macos *has* `/etc/resolv.conf` (:
