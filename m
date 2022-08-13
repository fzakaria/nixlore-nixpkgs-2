From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Sat, 13 Aug 2022 03:33:43 +0000
Message-ID: <183712.c1213643997@nixpkgs.nixlore.dev>
In-Reply-To: <183712@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#issuecomment-1213643997
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I may be misunderstanding how we handle frameworks, but it looks like the Foundation input shouldn't be required (it is, though, and it seems like that may be a bug with how we package the 10.12 SDK (as opposed to the 11.0 SDK, which is used by default on aarch64)). I'll loop back on this when I get the chance to ask someone knowledgeable.
2. Would it perhaps be better/more consistent to use the same `runCommand` invocation and explanation comment that the other packages you linked do for libproc? (Is there a reason you didn't do that? Was it because yours was shorter or because it didn't work or something? (Just curious, yours does work :))
