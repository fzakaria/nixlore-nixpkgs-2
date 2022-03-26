From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Sat, 26 Mar 2022 20:54:26 +0000
Message-ID: <147388.c1079772988@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#issuecomment-1079772988
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately an empty vendor sha doesn't work.
> 
> Let me try to find the offending library, maybe we can fix it upstream.

Oh the empty SHA was only because I did not find the MacOS one. Also if we stay in the if route, we need to check `aarch64-darwin` too.
