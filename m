From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: remove bufsize=1 from Popen calls
Date: Sun, 25 Oct 2020 15:12:11 +0000
Message-ID: <101538.c716163723@nixpkgs.nixlore.dev>
In-Reply-To: <101538@nixpkgs.nixlore.dev>
References: <101538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101538#issuecomment-716163723
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed because there is no test called `installer`.

@ofborg test bittorrent installer.simple acme
