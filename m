From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Fri, 27 Jan 2023 17:04:02 +0000
Message-ID: <211548.c1406792741@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1406792741
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the behavior even when disabling MGLRU just after boot. There are no hangs for some time afterwards, but they eventually start and get progressively worse, just like with MGLRU enabled.
