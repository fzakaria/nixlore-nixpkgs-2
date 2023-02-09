From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 10:04:48 +0000
Message-ID: <215450.c1423928596@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423928596
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is I know the browser dependencies are installed as I have `firefox` and `chrome` currently installed on my system and working.
`playwright` is just not symlinked correctly to Nix Store locations...
Any suggestion?
I noticed that someone mentioned using `pythonPackages.playwright.browsers` for Node as well, but I am neither trying to build a Node app nor a Python app, I just want to use the CLI tool.
