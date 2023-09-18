From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 11:11:23 +0000
Message-ID: <255844.c1723196980@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1723196980
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim To clarify, my comment was why (or how, even) we were compiling protobuf without specifying any C++ version at all, making me assume we're using a pretty old C++ version yet somehow able to compile protobuf.

However, I've just looked through the docs of `g++` and it turns out `gnu++14` is the default C++ version, so in fact we are compiling with C++ 14 after all.
