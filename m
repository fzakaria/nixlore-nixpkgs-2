From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: refactor config generation
Date: Fri, 17 Mar 2023 14:34:32 +0000
Message-ID: <221632.c1473938956@nixpkgs.nixlore.dev>
In-Reply-To: <221632@nixpkgs.nixlore.dev>
References: <221632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221632#issuecomment-1473938956
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, you should use an `extraRule` for `wheel` with all of those settings; I _think_ that should cause the "default" wheel rule to be replaced...

While I'm not necessarily opposed to that, I don't really want to add to the list of options when it's already covered by `extraRules` (the only reason `wheelNeedsPassword` exists is for parity with the `sudo` module).
