From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 21:02:24 +0000
Message-ID: <147453.c980434052@nixpkgs.nixlore.dev>
In-Reply-To: <147453@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#issuecomment-980434052
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Could you explain a bit, what is the issue here? You've said that the `libresolv` doesn't build on aarch64-darwin, so I assumed that the we might be using an impure libresolv from /usr/lib instead of the Open Source build, but that's not the case. How can `libresolv` be broken if  the stdenv is not?
