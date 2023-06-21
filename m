From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 17:47:11 +0000
Message-ID: <232963.c1601312687@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1601312687
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless, to fix that runc cve for 1.26, I've opened #239030 

I am curious what the expectations are here for using knownVulnerabilities.
Basically, the relevant CVEs require that you're using k8s in a specific way, so they don't apply universally (I know I don't have any worries about em for my cluster).
I'd also guess that most people running kubernetes already have to keep on track of upstream information about it since it's such a complex system.

Is adding the cve as a "known vulnerability" for a few days to weeks (depending how quick we get a fix merged) the expected thing to do here?
