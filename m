From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server hangs on some systems, but not on others
Date: Tue, 23 Nov 2021 02:08:22 +0000
Message-ID: <145791.c976101905@nixpkgs.nixlore.dev>
In-Reply-To: <145791@nixpkgs.nixlore.dev>
References: <145791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145791#issuecomment-976101905
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly no expert in regard to OS details. In general I think hls shouldn‘t hang, no matter how weird the environment it’s in. So this is probably a bug worth reporting upstream?
Have you tried to install hls via other means (e.g. ghcup) and witnessed a different behavior?
One possible problem I can think of would be if you have a ghc or cabal from the host system in your environment. That could cause trouble. (But still, it shouldn‘t hang.)
