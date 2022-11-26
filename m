From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Sat, 26 Nov 2022 22:28:29 +0000
Message-ID: <200475.c1328124098@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1328124098
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe, there should be a discussion on (a) what is the objective of lockfile reduction in nixpkgs? (b) how to balance this out with our objective of observability/SBOMs/supply chain security/transparency/auditability/etc. ?
> 
> Odd idea for (b): how about dumping a list of dependencies in a separate `output`?

It would be an idea, involving @nikstur as he has been working on https://github.com/nikstur/bombon for which this can be of interest.

Also, there was the idea of having a `passthru.ssc.cycloneDX` thing going in the NixOS SLSA matrix channel.
