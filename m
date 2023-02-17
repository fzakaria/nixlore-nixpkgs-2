From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix NIX_* environment propagations to scons
Date: Fri, 17 Feb 2023 22:21:06 +0000
Message-ID: <213030.c1435342093@nixpkgs.nixlore.dev>
In-Reply-To: <213030@nixpkgs.nixlore.dev>
References: <213030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213030#issuecomment-1435342093
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think your version of this patch is great.  Mine hewed as closely to the original Godot behaviour as possible — you've gone much further and made sure it makes no changes to the nixpkgs-provided environment, which I think is exactly what we want to do.  As you say, I think the original Godot behaviour was a bit of a hack to start with.  I recommend we keep these changes.
