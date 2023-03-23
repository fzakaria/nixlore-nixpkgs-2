From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 18:46:44 +0000
Message-ID: <222273.c1481722891@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1481722891
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `timm`: the error is due to pytorch expecting new interfaces from optimizers; I think the fix is to update `timm`, which is better done in a follow-up PR, because it introduces some new dependencies (e.g. `safetensors` https://github.com/NixOS/nixpkgs/issues/222773, a rust project with python bindings). I don't want to spend time on this rabbit hole just yet.
