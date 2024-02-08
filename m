From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add mdformat plugins
Date: Thu, 08 Feb 2024 00:10:21 +0000
Message-ID: <241266.r1869049248@nixpkgs.nixlore.dev>
In-Reply-To: <241266@nixpkgs.nixlore.dev>
References: <241266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241266#pullrequestreview-1869049248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason you use `buildInputs` rather than `propagatedBuildInputs`? See https://github.com/NixOS/nixpkgs/issues/287074.
Why are the commit messages not prefixed with `python311Packages.`?
This should be fixed or the commits reverted asap.
