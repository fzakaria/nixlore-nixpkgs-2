From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Wed, 26 May 2021 08:45:43 +0000
Message-ID: <124372.c848588182@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848588182
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was too fast with bisect as @bobrik pointed out I missed the fact that nixpkgs doesn't have linear history. @vcunat sorry for dragging you and @bobrik into it 🙂  You got it right, the root cause of the issue is actually broken sandbox.
