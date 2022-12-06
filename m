From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: remove the need for qualifications
Date: Tue, 06 Dec 2022 17:22:12 +0000
Message-ID: <203779.c1339718152@nixpkgs.nixlore.dev>
In-Reply-To: <203779@nixpkgs.nixlore.dev>
References: <203779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203779#issuecomment-1339718152
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could move `/run/current-system/sw/bin` further up in your `PATH`.

Or we could put these firejail wrappers in `/run/wrappers/bin`, which is really for SUID/SGID binaries. Not sure if that's a good idea.
