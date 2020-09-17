From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-info: fix build
Date: Thu, 17 Sep 2020 09:10:54 +0000
Message-ID: <98054.c694104331@nixpkgs.nixlore.dev>
In-Reply-To: <98054@nixpkgs.nixlore.dev>
References: <98054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98054#issuecomment-694104331
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk `ethash` and `ethminer` depends on `opencl-info`

I wonder where any of the dependencies for `ethash` come from? It builds fine when removing all of the `buildInputs`, and the source code does not seem to contain any references to Boost or OpenCL.

cc @nand0p
