From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc's include order differs between glibc and musl
Date: Sun, 17 Apr 2022 08:31:57 +0000
Message-ID: <142066.c1100831304@nixpkgs.nixlore.dev>
In-Reply-To: <142066@nixpkgs.nixlore.dev>
References: <142066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142066#issuecomment-1100831304
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's still a problem. musl still injects it's headers before gcc's headers.
