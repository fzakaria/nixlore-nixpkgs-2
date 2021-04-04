From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Sun, 04 Apr 2021 17:58:25 +0000
Message-ID: <118479.c813073532@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813073532
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's quite a few packages that depend on mesa because require libgbm.  This is still a bit of a problem because `mesa.dev` still depends on the mesa drivers.  Maybe it would be good to extract libgbm to a separate derivation, or make extra outputs for gbm and gbmdev.

EDIT: this has been fixed in the meantime.  mesa.dev no longer depends on mesa.drivers.
