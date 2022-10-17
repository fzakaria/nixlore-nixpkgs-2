From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVE-20221017-0001: PolyMC appears to be compromised
Date: Mon, 17 Oct 2022 21:34:02 +0000
Message-ID: <196460.c1281524410@nixpkgs.nixlore.dev>
In-Reply-To: <196460@nixpkgs.nixlore.dev>
References: <196460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196460#issuecomment-1281524410
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of yanking, there's a `meta` attribute that can be used for insecure packages, the `OVE` link could be used I suppose. See `meta.knownVulnerabilities` uses.
