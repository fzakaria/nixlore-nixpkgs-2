From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: set knownVulnerabilities
Date: Fri, 10 Sep 2021 12:04:51 +0000
Message-ID: <137237.c916851995@nixpkgs.nixlore.dev>
In-Reply-To: <137237@nixpkgs.nixlore.dev>
References: <137237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137237#issuecomment-916851995
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at release cycles we will always have one version of Go that goes EOL in the middle of the stable lifecycle.
A possible solution would be to have one recommended version in stable and clearly state that the previous version is only kept until its EOL to ease transitioning (e.g. by adding a deprecation warning).
(Commenting from a security perspective, I'm not very familiar with the Go ecosystem.)
