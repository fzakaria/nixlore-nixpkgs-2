From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Fri, 19 May 2023 17:18:03 +0000
Message-ID: <223282.c1554995438@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1554995438
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nedwill
The problem for me was the use of the llvm `release_version` -- the derivation was trying to include a directory at `/16.0.1` while the actual location built by llvm 16 is just `/16`.
