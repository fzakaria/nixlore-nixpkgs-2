From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-smartctl-exporter: fix evaluation after adding cfg.extraFlags
Date: Thu, 13 Apr 2023 15:28:55 +0000
Message-ID: <226026.c1507173739@nixpkgs.nixlore.dev>
In-Reply-To: <226026@nixpkgs.nixlore.dev>
References: <226026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226026#issuecomment-1507173739
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix. Seemed like just combining lists should be enough.

I tried testing it by using `disabledModules` and `imports` from local copy, but since this is not a normal module and it's loaded via a meta module that generalizes the exporters it doesn't work unless whole channel is used. Annoying.
