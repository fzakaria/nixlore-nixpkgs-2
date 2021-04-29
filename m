From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ombi: 4.0.1292 -> 4.0.1345
Date: Thu, 29 Apr 2021 08:20:05 +0000
Message-ID: <120637.c829036386@nixpkgs.nixlore.dev>
In-Reply-To: <120637@nixpkgs.nixlore.dev>
References: <120637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120637#issuecomment-829036386
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andreabedini yep, that's what I think.

@SuperSandro2000 I changed the derivation a little bit. I saw on hydra that it doesn't build on darwin because of patchelf. So I added `autoPatchelfHook` and `fixDarwinDylibNames`. I also fixed the test suite because it complained about the default user.
