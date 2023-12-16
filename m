From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: game-porting-toolkit
Date: Sat, 16 Dec 2023 04:10:18 +0000
Message-ID: <236414.c1858709193@nixpkgs.nixlore.dev>
In-Reply-To: <236414@nixpkgs.nixlore.dev>
References: <236414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236414#issuecomment-1858709193
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>It turns out that D3DMetal is usable with Wine staging without any additional patches to Wine required. I have a version of my FFXIV derivation using D3DMetal with Wine 9.0-RC1 staging plus the msync patches. I'll play with it some more and get a darwin.d3dmetal derivation out this weekend.</del>

Upon further testing, I was wrong. There’s a loader patch that’s needed. I’ll continue seeing this weekend if I can get it work. One complication is it only supports running under Rosetta 2. It won’t work on actual x86_64-darwin hardware. I don’t think it’s possible to represent that in `meta.platforms` ….
