From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix `NIX_LDFLAGS` propagation to `ld` wrapper
Date: Mon, 21 Aug 2023 13:48:52 +0000
Message-ID: <250500.r1587034967@nixpkgs.nixlore.dev>
In-Reply-To: <250500@nixpkgs.nixlore.dev>
References: <250500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250500#pullrequestreview-1587034967
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not knowledgable about these core features of the stdenv/cc-wrappings but I doubt setting these env vars could break anything for our internal usages of FHSEnvs which concern the runtime wrapping of proprietary binaries.
