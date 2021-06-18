From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dr14_tmeter: use ffmpeg 4
Date: Fri, 18 Jun 2021 20:41:20 +0000
Message-ID: <125241.r687716169@nixpkgs.nixlore.dev>
In-Reply-To: <125241@nixpkgs.nixlore.dev>
References: <125241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125241#pullrequestreview-687716169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-python packages shouldn't be in `propagatedBuildInputs`. Their paths should be patched into the source or added to `$PATH` using `makeWrapperArgs`.
