From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 20:07:54 +0000
Message-ID: <137127.c1186280669@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186280669
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadrian is nicer to modify than Make, but from the Nixpkgs standpoint we're not reading/writing Haskell just running a black box, and the fact that Hadrian does much more singing and dancing than Make is very noticeable downside.

I am happy to write whatever I need to write to convince the Haskell community that building GHC without Make or Hadrian is less costly --- easier and more maintainable --- than people imagine. Indeed we've discussed that many times. I comment here as this thread points out the benefits might be greater than people think too. Some combination of the costs being less and the benefits being greater will be needed to get this over the finish line, and this thread is a key resource for the latter.
