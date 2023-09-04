From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Mon, 04 Sep 2023 12:17:56 +0000
Message-ID: <252980.c1705170200@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-1705170200
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is reproducible and indeed turning on request buffering fixes the problem. I'll do some more thorough research, then we'll see if it should be optional or not.
