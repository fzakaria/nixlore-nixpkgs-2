From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Tue, 10 Oct 2023 17:00:41 +0000
Message-ID: <258328.c1755876613@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1755876613
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt `rocmPackages.llvm.clang-unwrapped` and inspected to make sure it was indeed being built with `-O3`.

Maybe the build for `rocsolver` really is just insanely slow, it's been 1h20m on a 192 core/1TB RAM EPYC machine.
