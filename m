From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable unit tests
Date: Mon, 26 Sep 2022 02:38:46 +0000
Message-ID: <192962.c1257400152@nixpkgs.nixlore.dev>
In-Reply-To: <192962@nixpkgs.nixlore.dev>
References: <192962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192962#issuecomment-1257400152
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try disabling the `netmgr` test on Darwin (as that's the only one that's failing)?

Not really sure if BIND is supported on Darwin, tbf.
