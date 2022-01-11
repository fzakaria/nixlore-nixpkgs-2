From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-1789-g43d1b6fe
Date: Tue, 11 Jan 2022 06:27:05 +0000
Message-ID: <154411.c1009637320@nixpkgs.nixlore.dev>
In-Reply-To: <154411@nixpkgs.nixlore.dev>
References: <154411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154411#issuecomment-1009637320
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might need some guidance here: the build fails, but I am not entirely sure why.

The bazel toolchain actually pulls additional dependencies for a hermetic build, looks like it can't reach github.com - I suppose this might be intentional (to enforce hermetic build within nixos), but in that case - how can I make bazel succeed here ?
Or was it just a glitch and the build needs to be restarted ?
