From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Mon, 02 Oct 2023 23:37:45 +0000
Message-ID: <258614.c1743921851@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1743921851
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I had a quick look and the libunwind issue isn't actually to do with libunwind; I can't use the clang built from this to build a C file that includes <stddef.h> either. I guess the wrapper isn't setting some of the include locations correctly?
