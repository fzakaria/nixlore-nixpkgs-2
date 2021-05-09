From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: scli
Date: Sun, 09 May 2021 08:48:54 +0000
Message-ID: <120615.c835749598@nixpkgs.nixlore.dev>
In-Reply-To: <120615@nixpkgs.nixlore.dev>
References: <120615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120615#issuecomment-835749598
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm looking for some more experienced nixpkgs people here, because scli relies on the fact you have signal-cli in your `PATH` at runtime to do login management etc. but I can't figure out how to ensure it's installed alongside scli, i.e. have signal-cli be in `result/bin` alongside scli, without then conflicting with the signal-cli package itself.
My first attempt is here: #122315

[Relevant scli documentation](https://github.com/isamert/scli#registering-or-linking-your-device)
