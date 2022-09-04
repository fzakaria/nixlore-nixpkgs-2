From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-nspawn: NixOS conf only allows to map a single port
Date: Sun, 04 Sep 2022 09:11:34 +0000
Message-ID: <189506.c1236294745@nixpkgs.nixlore.dev>
In-Reply-To: <189506@nixpkgs.nixlore.dev>
References: <189506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189506#issuecomment-1236294745
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco @poscat0x04 
I'm glad the feature exists, but without discoverability, it's almost like secret.
I'm thinking about making a PR adding one sentence to all `*Config`, like:
- "To specify an attribute multiple times, join their values in one array"
- "Use an array of values to instantiate an attribute multiple times"

wdyt?
