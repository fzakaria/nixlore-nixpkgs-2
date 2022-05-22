From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sun, 22 May 2022 10:49:11 +0000
Message-ID: <173631.c1133868374@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133868374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elfcat looks like the vendoring in buildRustPackage is broken. The code run there is before any rustc binary is involved.
