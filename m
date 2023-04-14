From: "st0ne" <st0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asterisk failed after upgrade from 22.05 to 22.11
Date: Fri, 14 Apr 2023 10:54:01 +0000
Message-ID: <208165.c1508324769@nixpkgs.nixlore.dev>
In-Reply-To: <208165@nixpkgs.nixlore.dev>
References: <208165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208165#issuecomment-1508324769
X-GitHub-Login: st0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can reproduce this issue. It is also fixed by copying core-en_US.xml from nix-store to target folder.
