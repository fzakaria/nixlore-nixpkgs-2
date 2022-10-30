From: "justsomehumanbeing" <justsomehumanbeing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Sun, 30 Oct 2022 11:52:25 +0000
Message-ID: <143811.c1296233854@nixpkgs.nixlore.dev>
In-Reply-To: <143811@nixpkgs.nixlore.dev>
References: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811#issuecomment-1296233854
X-GitHub-Login: justsomehumanbeing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this was really confusing.
Especially as I learned that non-NixOS related documentation often is not helpful as NixOS handles things differently
it took me quite a while to figure out that I should replace `multi-user.target` by `default.target`.

Please update the documentation.
