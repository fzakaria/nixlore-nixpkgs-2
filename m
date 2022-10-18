From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.59.2 -> 0.61.0
Date: Tue, 18 Oct 2022 00:28:11 +0000
Message-ID: <196496.c1281659967@nixpkgs.nixlore.dev>
In-Reply-To: <196496@nixpkgs.nixlore.dev>
References: <196496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196496#issuecomment-1281659967
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests are not failing, but I saw this was in the logs:
> 
> ```
> Failed to run rustfmt: cannot find binary path (non-fatal, continuing)
> ```
> 
> Will mark as ready for review when that is fixed.

This is also the behavior on master, will assume it isn't a problem.
`rustfmt` of bindings does work when I run the binary locally.
