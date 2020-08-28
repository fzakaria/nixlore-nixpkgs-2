From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: set runtime_library_dirs too
Date: Fri, 28 Aug 2020 03:11:58 +0000
Message-ID: <96423.c682300701@nixpkgs.nixlore.dev>
In-Reply-To: <96423@nixpkgs.nixlore.dev>
References: <96423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96423#issuecomment-682300701
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is an issue for the proprietary alternatives like `mkl` or `cuda`, where we don't set the RPaths of the binaries themselves due to licensing restrictions and thus need the numpy cfg to handle it, unlike for `openblas`?
