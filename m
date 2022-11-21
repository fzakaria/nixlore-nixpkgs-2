From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: prefer local builds
Date: Mon, 21 Nov 2022 18:49:48 +0000
Message-ID: <202174.c1322502804@nixpkgs.nixlore.dev>
In-Reply-To: <202174@nixpkgs.nixlore.dev>
References: <202174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202174#issuecomment-1322502804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All these derivations are quick to finish but take as inputs all the runtime closure of the container image we're building.

This means we copy them to the local machine anyway.

---

IMO I would love the builder protocol to be smart about this and just build thin wrappers where most things are already cached or in the end going to be copied.
