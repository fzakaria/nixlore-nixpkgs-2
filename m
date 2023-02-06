From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker: 0.6.0 -> 0.6.1
Date: Mon, 06 Feb 2023 16:12:25 +0000
Message-ID: <214913.c1419341667@nixpkgs.nixlore.dev>
In-Reply-To: <214913@nixpkgs.nixlore.dev>
References: <214913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214913#issuecomment-1419341667
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the above for the first issue. For the second, while `qt6Packages.callPackage` doesn't have this issue, for Qt 5, you should override stdenv with darwin.apple_sdk_11_0.stdenv, since Qt 5.15.8+ is built with macOS 11 SDK in nixpkgs.
