From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: broken on i686
Date: Wed, 04 May 2022 16:10:58 +0000
Message-ID: <153528.c1117540854@nixpkgs.nixlore.dev>
In-Reply-To: <153528@nixpkgs.nixlore.dev>
References: <153528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153528#issuecomment-1117540854
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried different configurations and was able to complete the building without any memory issue by setting separateDebugInfo to false.

Interesting. Thanks for trying this. It was very painful to experiment with different configurations as it required too many hours to build on my computer.

AFAIK, Firefox had a different issue which didn't involve linker. It was probably a compiler.

Do you think it's sustainable? I mean, will it still be possible to build next year? Because a year ago it didn't require that trick either. I'm quite pessimistic about browsers on 32-bit architecture as is already evident from Firefox :( Also, there were similar troubles with Haskell (Pandoc) and Qt. Considering that Hydra doesn't have most 32-bit software in a binary cache and that it's often required to set `doCheck=false` in order to build it, it's really a huge pain to install NixOS on i686 arch.
