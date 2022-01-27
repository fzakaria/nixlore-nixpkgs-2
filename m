From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Thu, 27 Jan 2022 20:54:01 +0000
Message-ID: <156808.c1023629730@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1023629730
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the `checkInputs` solution as suggested by @ndl and sure enough it works! This PR is ready to review/merge. New commits pushed (https://github.com/NixOS/nixpkgs/commit/93f88be7d11bb7bf62bcd9b8767db41cb9d68b03).

objax did not need any changes after #156909.
