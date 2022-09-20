From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: 1.7.0.0 -> 1.8.0.0
Date: Tue, 20 Sep 2022 14:38:05 +0000
Message-ID: <191987.c1252453216@nixpkgs.nixlore.dev>
In-Reply-To: <191987@nixpkgs.nixlore.dev>
References: <191987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191987#issuecomment-1252453216
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly not striving for local coherence apparently creates linking issues, at least when linking the hls for 9.0.2 statically. Now I fear that in the dynamically linked builds those linking issues could happen at runtime. I don‘t know enough about linking to tell if that’s true. Maybe we need another way …
