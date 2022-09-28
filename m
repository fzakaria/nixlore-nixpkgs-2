From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Wed, 28 Sep 2022 12:20:49 +0000
Message-ID: <163583.c1260822508@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-1260822508
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, returned working on this again. It seems the best choice is Psych Engine, which allow for runtime modification to be applied (althought it still require it to be installed relative to the executable folder). I have an old patch that allow it to instead read from ~/.local/something, but I plan to improve it to allow both and to upstream it.

(but it otherwise compile and work, with not-yet-commited change)
