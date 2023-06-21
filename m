From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 15:46:58 +0000
Message-ID: <232963.c1601087656@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1601087656
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of `knownVulnerabilities` was that it's to be used when an update can't be done instead for an extended period of time.

I don't think we'll take unusually long here.

Also, mind referencing the CVEs? If it's something that can be attacked without already having k8s api credentials, that's probably worth something more drastic, but if it's like what I linked above, that requires an attacker to already be able to configure k8s volume mounts and run arbitrary containers, I'm a bit less worried.
People running untrusted multi-tenant k8s clusters are the minority.
