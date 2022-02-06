From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptopp: add an option to build with OpenMP
Date: Sun, 06 Feb 2022 19:52:30 +0000
Message-ID: <158367.c1030901905@nixpkgs.nixlore.dev>
In-Reply-To: <158367@nixpkgs.nixlore.dev>
References: <158367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158367#issuecomment-1030901905
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using libtool from nixpkgs isn't the right way.
Back to (properly) using `ar` from Darwin stdenv.
