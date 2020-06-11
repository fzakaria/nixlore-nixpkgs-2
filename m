From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: 1.45.1 -> 1.46.0
Date: Thu, 11 Jun 2020 14:40:12 +0000
Message-ID: <90125.c642702424@nixpkgs.nixlore.dev>
In-Reply-To: <90125@nixpkgs.nixlore.dev>
References: <90125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90125#issuecomment-642702424
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to introduce a small script to automatically update versions? If so, what tech is considered OK for this task (such that perhaps later on it is possible to automate on a bigger scale in NixPkgs)? ping @Mic92 .

I don't think there is standardised tech for this; perhaps something to integrate it with nixpkgs-auto-upgrade would be nice. An "update-script" meta field?
