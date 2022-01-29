From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.3.1 -> 4.3.2
Date: Sat, 29 Jan 2022 23:16:26 +0000
Message-ID: <157073.c1025004958@nixpkgs.nixlore.dev>
In-Reply-To: <157073@nixpkgs.nixlore.dev>
References: <157073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157073#issuecomment-1025004958
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it to start, I have the same issue before this new version though.
I am trying to run with `./result/bin/xpra start --daemon=no --fake-xinerama=no --bind-tcp=127.0.0.1:10000`

I think this is the main error
`parse_vt_settings: Cannot open /dev/tty0 (Permission denied)`
