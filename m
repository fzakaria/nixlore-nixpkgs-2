From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mrsh fails tests: 22/22 word.sh FAIL 0.05s exit status 1
Date: Fri, 29 Oct 2021 17:21:47 +0000
Message-ID: <143686.c954913772@nixpkgs.nixlore.dev>
In-Reply-To: <143686@nixpkgs.nixlore.dev>
References: <143686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143686#issuecomment-954913772
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to commit bdda9a2ed5463e7340b47d9ca538c8dc5acba76c `bash: 4.4 -> 5.1`
