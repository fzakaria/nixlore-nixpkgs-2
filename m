From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflowWithCuda fails to detect GPU
Date: Fri, 18 Jun 2021 16:34:06 +0000
Message-ID: <127329.c864154913@nixpkgs.nixlore.dev>
In-Reply-To: <127329@nixpkgs.nixlore.dev>
References: <127329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127329#issuecomment-864154913
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see that `libcuda.so` is not there, and I think I need to install CUDA toolkit 11 for it to work.

EDIT: an alternative I'm trying now is to checkout Nixpkgs at a point where `python37Packages.tensorflowWithCuda` worked with CUDA toolkit 10.1. (1e19d446bfadb076726745c526839b33d1ebede3)
