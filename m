From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isync / mbsync: SSL error "Socket error: ... unexpected eof while reading"
Date: Sun, 27 Nov 2022 10:57:52 +0000
Message-ID: <202595.c1328220826@nixpkgs.nixlore.dev>
In-Reply-To: <202595@nixpkgs.nixlore.dev>
References: <202595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202595#issuecomment-1328220826
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.
Seems to be a known issue with an upstream patch available. Could someone test/confirm if https://github.com/NixOS/nixpkgs/pull/203227 fixes it?
