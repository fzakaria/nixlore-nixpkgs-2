From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: patch segfault on resolving .local addresses
Date: Fri, 11 Mar 2022 13:31:39 +0000
Message-ID: <163549.c1065116003@nixpkgs.nixlore.dev>
In-Reply-To: <163549@nixpkgs.nixlore.dev>
References: <163549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163549#issuecomment-1065116003
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are supposed to check that the changes work to avoid preventable stalling of the branch, which you did. But yeah, stabilization in the `staging-next` is what we strive for. Though, the [process](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-commit-policy) obviously cannot reveal any bugs not covered by a hydra job.

So it should be good to merge. Usually, we would also wait for CI to finish but that probably will not work here, with the stdenv rebuild.
