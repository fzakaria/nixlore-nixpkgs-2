From: "alexbiehl" <alexbiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Properly add /nix/ and /nix/store/ first to layer.tar
Date: Sun, 24 May 2020 11:20:11 +0000
Message-ID: <88762.c633215948@nixpkgs.nixlore.dev>
In-Reply-To: <88762@nixpkgs.nixlore.dev>
References: <88762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88762#issuecomment-633215948
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. But I think that is a bigger sweep as we hard code and assume /nix/store in several places in the docker builder. I suggest to get this patch in to fix the issue at hand and tackle the rewrite to builtins.storeDir in the next patch.
