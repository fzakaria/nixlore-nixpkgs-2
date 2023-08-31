From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 02:55:00 +0000
Message-ID: <252281.c1700297138@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#issuecomment-1700297138
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Unfortunately, some of the dependencies needed to build this are not supported on `aarch64-darwin` or `x86_64-darwin`

This work should definitely be included though. Could you add a conditional for the platform and instead install the binary for the platforms mentioned above?

Thanks for your time and work on this!

https://github.com/NixOS/nixpkgs/assets/5586615/970b66bc-c23c-4c8f-9351-61358f0c5a36
