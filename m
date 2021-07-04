From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: increase timeout to 86400s (24h)
Date: Sun, 04 Jul 2021 19:34:40 +0000
Message-ID: <129212.c873648850@nixpkgs.nixlore.dev>
In-Reply-To: <129212@nixpkgs.nixlore.dev>
References: <129212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129212#issuecomment-873648850
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced this will help: we're hitting the nix `max-silent-time` timeout, not the overall build timeout - so we should be setting meta.maxSilent, not meta.timeout:
> 
> https://sourcegraph.com/github.com/NixOS/hydra@b6921c20068b41aa083af7da3da584289a665311/-/blob/src/hydra-eval-jobs/hydra-eval-jobs.cc?L172:22

Ah, indeed. I'll make a PR, thanks!
