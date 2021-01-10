From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 10 Jan 2021 19:39:59 +0000
Message-ID: <100861.c757531558@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-757531558
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a minor comment that doesn't warrant its own issue: the derivation doesn't include a .desktop file to start Mathematica. I would be surprised if it's not in the binary blob somewhere, and most likely the derivation just needs minor tweaking to include it.
