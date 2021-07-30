From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] installer images: Add available modules to stage-1 on ARM platforms
Date: Fri, 30 Jul 2021 17:44:04 +0000
Message-ID: <121720.c890052275@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720#issuecomment-890052275
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time I tried searching information about which CPUs supported LPAE, and was led to believe that all "relevant" (read: armv7 Cortex-A*) CPUs supported LPAE. Though I still can't find proper information about LPAE support, only some notes about "A7 and A15", by digging.

@lopsided98 We can remove this. armv7 as a whole is more important than only some.

When we'll need it for builders, we'll see how we'll handle it. Whether we add a new attribute (for more broad use) or "just" customize the kernel config in the builder's config.
