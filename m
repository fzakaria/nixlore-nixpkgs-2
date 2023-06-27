From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janusgraph: use upstream binary scripts
Date: Tue, 27 Jun 2023 10:43:30 +0000
Message-ID: <237644.r1500533637@nixpkgs.nixlore.dev>
In-Reply-To: <237644@nixpkgs.nixlore.dev>
References: <237644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237644#pullrequestreview-1500533637
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given that they require such nontrivial dependencies, I'm not so sure I like the upstream scripts over the one I originally generated.

IMO we're better off keeping this package's run scripts manageable and moving the service semantics into a separate layer, e.g. a NixOS module with systemd.
