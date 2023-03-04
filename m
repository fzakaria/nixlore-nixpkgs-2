From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sat, 04 Mar 2023 10:01:48 +0000
Message-ID: <219400.c1454685259@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1454685259
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this seems to break static build, see ofborg logs

This seems to be a more general problem with static libraries and separateDebugInfo. I opened an issue https://github.com/NixOS/nixpkgs/issues/219466
Meanwhile, I'll put this PR on hold.
