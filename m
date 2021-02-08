From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 08 Feb 2021 07:33:53 +0000
Message-ID: <107440.c774937548@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-774937548
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I was thinking that people would not use this function directly. My idea was that this function would be used inside of the buildMix function. People would then directly use the buildMix function.
I couldn't really figure out a use case for that function on its own.
The test was so that everybody could check that this function worked.
I'm more than happy to add docs if you think it could be useful.
(for me the docs would come in the next PR, the one about buildMix)
