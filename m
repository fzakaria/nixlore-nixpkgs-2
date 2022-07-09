From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build fails with logrotate config check error
Date: Sat, 09 Jul 2022 00:52:54 +0000
Message-ID: <180734.c1179447426@nixpkgs.nixlore.dev>
In-Reply-To: <180734@nixpkgs.nixlore.dev>
References: <180734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180734#issuecomment-1179447426
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok after much more struggle than necessary I could confirm that it's due to lack of sandbox and reproduce.
/tmp is out as well, but just using CWD works -- I'll update the PR in a minute

However I couldn't reproduce the checkConfig part not working  -- that one must be on your end.
