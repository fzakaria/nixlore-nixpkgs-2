From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Mon, 25 Jul 2022 02:02:12 +0000
Message-ID: <181900.c1193473234@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#issuecomment-1193473234
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will merge this after the checks pass.

> I don't have the time to look into how resholve (and its dependencies) work.

Valid point. I can however not recommend it strongly enough (and no, @abathur isn't paying me a commission). I have slowly been moving my own stuff over when I needed to touch the scripts anyway and this very weekend, it caught a missing dependency for me at time of deployment rather than runtime.
