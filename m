From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Mon, 30 Aug 2021 04:35:27 +0000
Message-ID: <136104.c908021252@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-908021252
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying some other randomly-generated strings, I notice that I must have gotten pretty (un)lucky: mkpasswd and crypt.crypt generate the same hash given the same salt, on many passwords. Just the first one I tried causes things to go off the rails (typical!) (:
