From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Fix the build in non-root sandboxes
Date: Mon, 15 Nov 2021 14:55:57 +0000
Message-ID: <144398.c968991000@nixpkgs.nixlore.dev>
In-Reply-To: <144398@nixpkgs.nixlore.dev>
References: <144398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144398#issuecomment-968991000
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this only an issue with `go_1_16` or does it need to be applied to `go_1_17` as well?

I actually didn’t try it with other go versions, but I guess it would need to be ported here as well since the upstream bug is still open
