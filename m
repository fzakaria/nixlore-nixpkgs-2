From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Thu, 31 Dec 2020 20:22:15 +0000
Message-ID: <107214.c753096153@nixpkgs.nixlore.dev>
In-Reply-To: <107214@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#issuecomment-753096153
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this now builds, thanks for catching all my sloppiness @lheckemann.

@matthewbauer I do agree with lots of that, actually. In particular, compiling a kernel is actually cross compilation, so while I do think kernel config could belong in some `hostPlatform` (because I don't mind doing all configuration per platform) it doesn't belong in the userland `hostPlatform`.

That said, I'm not really sure where the headers config ends and kernel config begins? Also do you know where to get the info for a complete-ish `linuxArch`?
