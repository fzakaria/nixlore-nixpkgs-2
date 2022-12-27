From: "alloveras" <alloveras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Tue, 27 Dec 2022 21:56:55 +0000
Message-ID: <206934.c1366199340@nixpkgs.nixlore.dev>
In-Reply-To: <206934@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#issuecomment-1366199340
X-GitHub-Login: alloveras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for xpc.h also https://github.com/NixOS/nixpkgs/pull/207104 may be needed + maybe some more fixes as I get more failures in different places after fixing xpc.h

It seems I've reached a point where I see similar errors to the ones you were seeing in your build. Before I go in too deep, should I look at resolving those as part of this PR or should I raise separate ones if I figure out how to address the compilation errors related to the Apple SDKs?
