From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.scipy` build failure on x86_64-linux as of `2da37482`
Date: Sun, 15 Jan 2023 03:59:21 +0000
Message-ID: <210797.c1383049342@nixpkgs.nixlore.dev>
In-Reply-To: <210797@nixpkgs.nixlore.dev>
References: <210797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210797#issuecomment-1383049342
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure what to make of as the cause of this issue. The last change to `scipy` was Nov 18, 2022: https://github.com/NixOS/nixpkgs/commit/1b3d8a0dc893d5382f00958bb0f7407b71bb68cf. Perhaps it was a change in `mesonpy`?
