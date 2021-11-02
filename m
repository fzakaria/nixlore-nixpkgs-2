From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Tue, 02 Nov 2021 05:28:52 +0000
Message-ID: <143847.c957113192@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-957113192
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three fixes work. Arch patch manually applied to fix line number differences, compiling with gcc11 the way indicated above, and manually back porting https://github.com/systemd/systemd/commit/e98d271e57f3d0356e444b6ea2d48836ee2769b0.
