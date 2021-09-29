From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide submodule to `security.wrappers` for older kernels
Date: Wed, 29 Sep 2021 22:11:05 +0000
Message-ID: <139957.c930582558@nixpkgs.nixlore.dev>
In-Reply-To: <139957@nixpkgs.nixlore.dev>
References: <139957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139957#issuecomment-930582558
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I wonder if there's something more universal that could be done to help point out all NixOS configuration conditionals that affect changed code paths.

This could have been catched earlier by having an older kernel NixOS test, I think there is one for the `_latest` kernels already. In general, I'm not sure: wouldn't evaluating all code path require turning off lazy evaluation, can Nix do that?
