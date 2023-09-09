From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable automatic plugins registration
Date: Sat, 09 Sep 2023 21:54:22 +0000
Message-ID: <254250.c1712648769@nixpkgs.nixlore.dev>
In-Reply-To: <254250@nixpkgs.nixlore.dev>
References: <254250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254250#issuecomment-1712648769
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm mostly interested in keeping the versions consistent. You can only use homemanager config for your main/default shell, but when you're trying to develop something and juggle versions (or even run two different ones at the same time) that falls apart, because you need two different configs.
