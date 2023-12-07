From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 16:26:19 +0000
Message-ID: <258614.c1845651343@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1845651343
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we absolutely have to do it, we can revert the change to require 10.13 and hope nothing breaks. Alternatively, once a major package needs LLVM 17 (like Rust or Chromium will eventually), build libcxxabi and compiler-rt with the 11.0 SDK until @toonn’s SDK update is ready.
