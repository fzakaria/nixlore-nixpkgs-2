From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: 2020.81 -> 2022.82
Date: Sat, 29 Oct 2022 23:12:28 +0000
Message-ID: <198528.c1296015654@nixpkgs.nixlore.dev>
In-Reply-To: <198528@nixpkgs.nixlore.dev>
References: <198528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198528#issuecomment-1296015654
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog seems maybe a bit large for backporting the bump. Things like `Removed Twofish cipher` could possibly break some existing stuff (but maybe that's a good thing in this case :sweat_smile: ).
The CVE references this PR https://github.com/mkj/dropbear/pull/128 which could possibly be backported.

I have no strong opinion either way.
