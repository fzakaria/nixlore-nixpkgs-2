From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.1 -> 0.3.2
Date: Sun, 13 Mar 2022 04:41:09 +0000
Message-ID: <163907.c1066025190@nixpkgs.nixlore.dev>
In-Reply-To: <163907@nixpkgs.nixlore.dev>
References: <163907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163907#issuecomment-1066025190
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela if we leave this open as draft it won't try again. Nixpkgs-update is trusting the updateScript knows what it is doing. I don't think it is appropriate to fix it in nixpkgs-update but we could permanently add it to the skiplist if you'd like.
