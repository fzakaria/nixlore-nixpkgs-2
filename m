From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Tue, 30 Mar 2021 15:55:40 +0000
Message-ID: <117902.c810379458@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-810379458
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Given the huge WebKit FFI-dependency, minor stuff like osicat does not look like worth optimising, especially with subsystem dependency lists hidden deeper inside etc.
>
>It's not just for size optimization but rather because osicat is a
>tricky dependency to work with because it tries to compile files to its
>directory when it's loaded.

That part about compiling a .so into its directory is actually easy (and I need it to work for CL-Fuse / QueryFS anyway, so I will keep it working in Nixpkgs…). Funnily enough, there is some issue on CCL that it tries to force recompiling a part of trivial-features (works fine with SBCL, though).
