From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 11:26:03 +0000
Message-ID: <255844.c1723216506@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1723216506
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the situation is different in when `stdenv.cc` is clang, because our default clang version is very old (llvm11). Setting c++14 in that situation should be fine, because it is not a downgrade from C++17.
