From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira: remove Fira Mono
Date: Mon, 10 Apr 2023 10:51:33 +0000
Message-ID: <222714.c1501672443@nixpkgs.nixlore.dev>
In-Reply-To: <222714@nixpkgs.nixlore.dev>
References: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714#issuecomment-1501672443
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My problem with this change is that it'll break downstream user's systems silently: Fira Mono will just disappear. Consequently this needs at least a changelog entry.

An alternative, non-breaking way of solving the inconsistency would be to drop `fira-mono` and alias it to `fira` (it's not called `fira-sans` anyways).
