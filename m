From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.10 -> 1.1.11
Date: Tue, 23 Aug 2022 20:10:36 +0000
Message-ID: <186705.c1224789293@nixpkgs.nixlore.dev>
In-Reply-To: <186705@nixpkgs.nixlore.dev>
References: <186705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186705#issuecomment-1224789293
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the build failed previously, but it looks like it built this time on both x86_64-darwin and aarch64-darwin, so all checks pass now. Before, it was failing to download one of the dependencies only on x86_64-darwin. The HTTP error was 503, so I assume it was a transient GitHub issue.
