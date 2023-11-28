From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 28 Nov 2023 11:47:09 +0000
Message-ID: <178717.r1752692858@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#pullrequestreview-1752692858
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I think that at this point we'd benefit from introducing some tests. We could expose some in singularity's passthru so that ofborg knows to rerun them as things change.

And maybe a matter for a separate PR, but a NixOS integration test executing `singularity run` with an image assembled using `singularity-tools` would be nice.

I don't know of too many singularity users in Nixpkgs so automated testing might really help with longer-term maintenance

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
