From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: make work on darwin
Date: Fri, 28 Jan 2022 12:22:21 +0000
Message-ID: <157134.r866075654@nixpkgs.nixlore.dev>
In-Reply-To: <157134@nixpkgs.nixlore.dev>
References: <157134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157134#pullrequestreview-866075654
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't fix the problem I mentioned in https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-939183539.

> this wrapper somehow wrote to the store, but I don't see how that could be unless there is a problem

What I said was: 

>  store paths get written to the vm config 

See: https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-940432249
