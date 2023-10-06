From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 19:14:48 +0000
Message-ID: <258614.c1751293838@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751293838
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, a pre-test script that just removes the files would stop them running. LLVM's testing infrastructure just runs any test it finds in the correct folders so removing them from the source wouldn't make it complain about missing tests it would just make it skip them
