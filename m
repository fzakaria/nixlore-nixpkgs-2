From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix: autoconf-2.13
Date: Fri, 11 Feb 2022 10:43:47 +0000
Message-ID: <156656.c1036073287@nixpkgs.nixlore.dev>
In-Reply-To: <156656@nixpkgs.nixlore.dev>
References: <156656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156656#issuecomment-1036073287
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the same test. xz is unused during the build and there is no reference to xz or lzma in all the binaries/scripts it produces.

I made a PR to remove it (linked above).
