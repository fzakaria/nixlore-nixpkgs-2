From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 16:35:27 +0000
Message-ID: <142218.c946900376@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-946900376
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an [amended version](https://github.com/erikarvstedt/nixpkgs/commits/use-buildDotnetModule) of this PR.
You can fetch it with `git fetch https://github.com/erikarvstedt/nixpkgs use-buildDotnetModule:use-buildDotnetModule`.
I've changed your commit to rename the nbxplorer binary to the downcase version that's currently used in nixpkgs. Using the other name would be a breaking change.

I've tested this PR with nix-bitcoin's VM test framework ([test script](https://gist.github.com/d5b25badb375973d2e34fee7b87a23e3)).

Thanks for `buildDotnetModule`, that's great work!
