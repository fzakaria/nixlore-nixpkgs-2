From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 04:06:56 +0000
Message-ID: <171418.c1116907080@nixpkgs.nixlore.dev>
In-Reply-To: <171418@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#issuecomment-1116907080
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This generally looks good to me. It looks like you made some attempt to backport changes to older LLVMs to keep things consistent? That's good. I asked @sternenseemann to review too. There's a lot of new passthru items and I think they are OK, but it's a good thing to get a second set of eyes upon.
