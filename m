From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 21 Feb 2023 04:43:37 +0000
Message-ID: <217243.c1437851016@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1437851016
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to make `cleanAttrs` opt-out any time soon (with perhaps defaults for allowing `pname`, `version`, and `src` to passthru), or will it take a lot of effort (do a lot of things in-tree depend on internal attrs)?
