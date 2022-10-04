From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Tue, 04 Oct 2022 14:04:12 +0000
Message-ID: <187636.c1267059933@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1267059933
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was something I stumbled on as well and can at least share my crack at it. I substituted libffi for Apple's system version, it also works but I could only find the trampoline that loads the library at runtime. https://github.com/emilytrau/nixpkgs/commit/56c849180f69a6deea074842b302c19845f17053
