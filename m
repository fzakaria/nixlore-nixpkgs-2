From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mimalloc: 2.0.0 -> 2.0.2
Date: Tue, 29 Jun 2021 01:19:42 +0000
Message-ID: <128579.c870155059@nixpkgs.nixlore.dev>
In-Reply-To: <128579@nixpkgs.nixlore.dev>
References: <128579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128579#issuecomment-870155059
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for future: mimalloc seems to keep two major versions maintained at the same time (at the time of writing). This derivation should've been broken off to `mimalloc_2` when 2.x.x was released, instead of doing 1.x.x -> 2.x.x imo. #116319

Doing this right now is quite late perhaps?

However when new major version is released and upstream keeps two or more major versions updated, then this should be kept in mind.
