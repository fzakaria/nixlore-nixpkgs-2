From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gnomeExtensions: normalize pnames
Date: Tue, 22 Jun 2021 12:33:01 +0000
Message-ID: <127499.c865943724@nixpkgs.nixlore.dev>
In-Reply-To: <127499@nixpkgs.nixlore.dev>
References: <127499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127499#issuecomment-865943724
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the attribute names were derived from pname. Now I get it. It took a while, as I was completely set on the idea that the change caused _build_ breakage. Now I feel silly because it mentions the fact in the commit message.

Anyway, https://github.com/NixOS/nixpkgs/pull/127784 restores the original attrnames.
