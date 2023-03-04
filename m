From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: split C++ library into separate output
Date: Sat, 04 Mar 2023 02:59:48 +0000
Message-ID: <216534.c1454350457@nixpkgs.nixlore.dev>
In-Reply-To: <216534@nixpkgs.nixlore.dev>
References: <216534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216534#issuecomment-1454350457
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, let's split headers. So now we have `out` which contains C library, `cxx` which contains C++ library (which depends on `out`), `dev` which contains headers and artificially pulls `out` and `cxx`; and `doc` which depends on nothing.
