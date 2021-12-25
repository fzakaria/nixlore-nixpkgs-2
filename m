From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.tensorflowWithCuda fails to build: can't load dynamic library libcudart.so.11.0
Date: Sat, 25 Dec 2021 13:57:45 +0000
Message-ID: <152064.c1001021252@nixpkgs.nixlore.dev>
In-Reply-To: <152064@nixpkgs.nixlore.dev>
References: <152064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152064#issuecomment-1001021252
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR #151909  adds `dontPatchELF = cudaSupport;` to `jaxlib`. Maybe the same thing needs to be added for tensorflow?

https://github.com/NixOS/nixpkgs/pull/151909/files#diff-8906f9e778af6b3dc2ab4057b61c97ee82f0f35b3d02f49a5beabb4de4d64c23R282-R284

// cc @ndl
