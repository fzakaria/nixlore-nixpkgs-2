From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Tue, 24 Aug 2021 18:23:37 +0000
Message-ID: <134917.c904872665@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-904872665
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From my experience 8G with `--cores 4` will be risky for some big builds (e.g. Firefox and I suspect gcc as well), even though it's plenty for most cases (e.g. `linux`).
> 
> 
> 
> `--cores 1` did the trick.

Thank the lord, if I had to debug a cross-cc breakage it'd push me over the edge of sanity!
