From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud no longer appears when loading games
Date: Sat, 13 May 2023 13:37:01 +0000
Message-ID: <230978.c1546654766@nixpkgs.nixlore.dev>
In-Reply-To: <230978@nixpkgs.nixlore.dev>
References: <230978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230978#issuecomment-1546654766
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh weird. I'll try looking into this. The only thing that really sticks out to me in the diff is possibly #228870? - but it seems unlikely. I'll do a git bisect to try to narrow it down better.
