From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.tensorflowWithCuda fails to build: can't load dynamic library libcudart.so.11.0
Date: Sun, 26 Dec 2021 19:36:42 +0000
Message-ID: <152064.c1001231498@nixpkgs.nixlore.dev>
In-Reply-To: <152064@nixpkgs.nixlore.dev>
References: <152064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152064#issuecomment-1001231498
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndl that was it.  I updated to `cb372c3b888` (latest unstable as of today) , and it compiles just fine.
