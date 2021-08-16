From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 11:13:07 +0000
Message-ID: <134215.c899427585@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899427585
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth that's indeed relevant here. The unpleasant thing with symlinks that dangle during merging is that they cannot be merged like directories. I think the greatest common divisior in this case is creating dangling symlinks with a warning, and failing on collision with a clear error message.
