From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.2.0 -> 15.2.1
Date: Sun, 07 Aug 2022 12:27:06 +0000
Message-ID: <183282.c1207397208@nixpkgs.nixlore.dev>
In-Reply-To: <183282@nixpkgs.nixlore.dev>
References: <183282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183282#issuecomment-1207397208
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlouzan the wrong version of the source would be used by everybody who is using the cache (including hydra). If somebody builds with a disabled cache their nix would fetch the URL and fail because the hashes are mismatching.
