From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Mon, 20 Feb 2023 19:06:58 +0000
Message-ID: <216864.c1437440689@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1437440689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just didn't know it's that large. I had thought it would be trivial :sweat:

I'll ask in the ROOT forum if there's a way to use the separated debug information, as it would hopefully not increase the closure size of `root.out` and other packages depending on it.

BTW, considering the huge size difference, is there something other than debug symbols that is normally stripped away?

Update: Here's the post in the ROOT Forum: https://root-forum.cern.ch/t/any-way-to-have-roots-builtin-stack-trace-use-seperated-debug-information/53702
