From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.6.10 -> 0.4.7.7
Date: Fri, 29 Apr 2022 12:27:03 +0000
Message-ID: <170682.c1113254537@nixpkgs.nixlore.dev>
In-Reply-To: <170682@nixpkgs.nixlore.dev>
References: <170682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170682#issuecomment-1113254537
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it can be optionally disabled, at least by not providing a libseccomp input?)

Disabled seccomp in 113ca3c (via a configure flag, removing libseccomp from inputs does not thing, because libseccomp is already present in the system as a dependency of something else).
