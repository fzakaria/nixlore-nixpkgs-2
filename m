From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: 1.1.9 -> 1.2.0
Date: Thu, 19 May 2022 01:29:47 +0000
Message-ID: <173541.c1130944348@nixpkgs.nixlore.dev>
In-Reply-To: <173541@nixpkgs.nixlore.dev>
References: <173541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173541#issuecomment-1130944348
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h Looks like `ofborg` has problems with `aarch64-darwin`.

- [changed paths](https://gist.github.com/GrahamcOfBorg/142f7622396b01c12d0d77d741948568) includes `i686-linux` instead of `aarch64-darwin` 
- only building on 3 platforms, missing `aarch64-darwin`
