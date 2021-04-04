From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New reproducibility NIX_CFLAGS_COMPILE breaks ccache caching
Date: Sun, 04 Apr 2021 04:13:28 +0000
Message-ID: <109033.c812968192@nixpkgs.nixlore.dev>
In-Reply-To: <109033@nixpkgs.nixlore.dev>
References: <109033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109033#issuecomment-812968192
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution referenced by the lean4 package works to trim out the `-frandom-seed`.
