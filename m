From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Crashes when displayManager.autoLogin is set
Date: Thu, 17 Sep 2020 14:17:54 +0000
Message-ID: <97795.c694267741@nixpkgs.nixlore.dev>
In-Reply-To: <97795@nixpkgs.nixlore.dev>
References: <97795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97795#issuecomment-694267741
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes :P But I mean, it's possible that it only needs one of `wants` or `after`, not both, or that, say, `multi-user.target` implies `systemd-user-session.services` so there's no need to explicitly list the latter.
