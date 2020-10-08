From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Drop spidermonkey from aliases
Date: Thu, 08 Oct 2020 17:08:54 +0000
Message-ID: <100026.c705705047@nixpkgs.nixlore.dev>
In-Reply-To: <100026@nixpkgs.nixlore.dev>
References: <100026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100026#issuecomment-705705047
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. I'm not entirely sure its the best way to do it, since it makes it very difficult to deprecate old versions. You know much more about that than I though. I merged this without waiting for input since it fixed a bug for now. Feel free to move it back to `aliases.nix` of course (although a comment that explains the reasoning would be good I think).
