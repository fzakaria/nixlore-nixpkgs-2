From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gallia: 1.0.3 -> 1.1.4
Date: Thu, 22 Dec 2022 21:28:11 +0000
Message-ID: <206209.c1363363795@nixpkgs.nixlore.dev>
In-Reply-To: <206209@nixpkgs.nixlore.dev>
References: <206209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206209#issuecomment-1363363795
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it required to somehow label the gallia package that it only runs on linux?

Add `platforms = platforms.linux;` to meta.
