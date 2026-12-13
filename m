From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: drop unused lua input
Date: Sun, 13 Dec 2026 22:53:50 +0000
Message-ID: <602031.r6322731803@nixpkgs.nixlore.dev>
In-Reply-To: <602031@nixpkgs.nixlore.dev>
References: <602031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602031#pullrequestreview-6322731803
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Built teeworlds and teeworlds-server at the base and with this PR: same files, and diffoscope only shows the output's own store path. Also builds on aarch64-linux and aarch64-darwin, and the NixOS test passes.

Reviewed-by: iedame <iedame@users.noreply.github.com>
