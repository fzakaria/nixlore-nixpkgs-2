From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Sun, 04 Sep 2022 11:18:02 +0000
Message-ID: <189639.c1236314981@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1236314981
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this!

Would it be possible to split the build of the web UI into its own
package, whose output would then be included when building the Go part?

This would allow:
- avoiding mixing the two (Node and Go) build environments,
- avoiding rebuilding the web UI when patching the Go sources,
- making the web UI optional more easily.
