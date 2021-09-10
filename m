From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: set knownVulnerabilities
Date: Fri, 10 Sep 2021 11:39:56 +0000
Message-ID: <137237.c916838812@nixpkgs.nixlore.dev>
In-Reply-To: <137237@nixpkgs.nixlore.dev>
References: <137237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137237#issuecomment-916838812
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to avoid doing this to avoid it getting backported to stable? (and wait until we can cleanly remove it instead) - otherwise we’ll have a repeat of 1.14’s deprecation.
