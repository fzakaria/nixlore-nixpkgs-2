From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Wed, 16 Feb 2022 03:22:49 +0000
Message-ID: <160256.c1041056348@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1041056348
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also add that sane support and netapi probably should build on Darwin, but the packages required for those features don’t currently build. I don’t really need Samba support, but I do plan on fixing sane-backends, so I can use it with my ScanSnap scanner (it’s available in MacPorts, so I assume it can be made to build on Darwin but just hasn’t).
