From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second Interface (wlp3s0) does not have external connectivity.
Date: Fri, 24 Jun 2022 17:08:46 +0000
Message-ID: <161610.c1165768415@nixpkgs.nixlore.dev>
In-Reply-To: <161610@nixpkgs.nixlore.dev>
References: <161610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161610#issuecomment-1165768415
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue. I think, that `networking.firewall.checkReversePath` should default to `loose` instead of `strict` when `kernelHasRPFilter` is `true`.
