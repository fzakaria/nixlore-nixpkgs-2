From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lanraragi
Date: Sat, 16 Sep 2023 11:14:12 +0000
Message-ID: <247103.c1722207237@nixpkgs.nixlore.dev>
In-Reply-To: <247103@nixpkgs.nixlore.dev>
References: <247103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247103#issuecomment-1722207237
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, kind of forgot about this.

About the progress:
I needed to add quite a few new perl packages to nixpkgs
I couldn't yet figure out how to get `Sys::CpuAffinity` working, so in the meantime I will be hardcoding `getNumCpus` to 1.
I will try to post the PR this weekend
