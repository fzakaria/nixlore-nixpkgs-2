From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Sat, 31 Dec 2022 16:01:27 +0000
Message-ID: <143811.c1368245724@nixpkgs.nixlore.dev>
In-Reply-To: <143811@nixpkgs.nixlore.dev>
References: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811#issuecomment-1368245724
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doc strings can be assembled with conditionals. Maybe add an internal option to distinguish between the user and system context, if we can't already discern that.
