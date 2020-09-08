From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailcatcher Ruby gem with native extension broken on macOS
Date: Tue, 08 Sep 2020 01:02:27 +0000
Message-ID: <96908.c688561293@nixpkgs.nixlore.dev>
In-Reply-To: <96908@nixpkgs.nixlore.dev>
References: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908#issuecomment-688561293
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I specifically installed the `eventmachine` gem and the native extension built just fine with Ruby 2.6.6.

@stravid What c/c++ toolchain is this using? Can you try building with clang from nixpkgs?
