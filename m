From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 14:02:09 +0000
Message-ID: <255844.c1723488708@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1723488708
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I've made the change you suggested, on darwin stdenv.cc defaults to the old clang, so protobuf would build with c++14 by default only on that platform.
let me know if that works for you and I'll make a PR to target staging.
