From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: remove vendoring using builtin capabilities
Date: Tue, 05 Oct 2021 17:21:45 +0000
Message-ID: <140612.c934609461@nixpkgs.nixlore.dev>
In-Reply-To: <140612@nixpkgs.nixlore.dev>
References: <140612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140612#issuecomment-934609461
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I've been thinking we may want to revert to `single-o3` compilation? I misread the readme originally, we probably want to have the fastest possible CBQN while incremental compilation doesn't matter to us anyways when packaging?
