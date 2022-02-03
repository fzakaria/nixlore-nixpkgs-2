From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious: startup fails with local database due to auth failures
Date: Thu, 03 Feb 2022 00:29:54 +0000
Message-ID: <157361.c1028487031@nixpkgs.nixlore.dev>
In-Reply-To: <157361@nixpkgs.nixlore.dev>
References: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361#issuecomment-1028487031
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this issue elsewhere, and it turned out nscd.service wasn't running (possibly addressed by #154928). If that also fixes your issue, then DynamicUser should probably be kept.
