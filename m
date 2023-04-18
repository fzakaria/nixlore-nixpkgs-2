From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 20:46:12 +0000
Message-ID: <226371.c1513774409@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513774409
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is needed for crystal < 1.8, the weird part is that even though lucky-cli (and any other latest crystal package that used the passthru) used crystal 1.8 - which uses pcre2 - it needed pcre1
