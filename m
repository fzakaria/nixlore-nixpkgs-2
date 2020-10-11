From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Sun, 11 Oct 2020 23:01:25 +0000
Message-ID: <100281.c706781272@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-706781272
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you're out of inodes instead of space? Don't know how tmpfs manages those, but you can check with df -i.
