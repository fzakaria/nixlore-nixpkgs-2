From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 17:06:37 +0000
Message-ID: <145955.c968328819@nixpkgs.nixlore.dev>
In-Reply-To: <145955@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#issuecomment-968328819
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the regression for aarch64-linux by editing out the check for __builtin_add_overflow. This shouldn't cause any issues because the compiler we're using is fixed, and the feature probably won't be removed anytime soon. (Tested with two random files on aarch64-linux)
