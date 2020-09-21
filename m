From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg freeoffice (softmaker) - sha256 missmatch
Date: Mon, 21 Sep 2020 18:00:15 +0000
Message-ID: <98385.c696275531@nixpkgs.nixlore.dev>
In-Reply-To: <98385@nixpkgs.nixlore.dev>
References: <98385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98385#issuecomment-696275531
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update for `freeoffice` is now in master. I have made a backport for 20.09 (#98411). I will also backport to 20.03, but for that we need to land #98413 in master first, because otherwise FreeOffice/SoftMaker Office segfault in various commands for a minute before starting.
