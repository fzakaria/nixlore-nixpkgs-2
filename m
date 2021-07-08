From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql 8.0.22 -> 8.0.25
Date: Thu, 08 Jul 2021 06:49:20 +0000
Message-ID: <129551.c876178007@nixpkgs.nixlore.dev>
In-Reply-To: <129551@nixpkgs.nixlore.dev>
References: <129551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129551#issuecomment-876178007
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @aanderse, thank you for your response.

I forgot to mention I already tried to set the `11, 14, 20` C++ standards to no avail. Specifically, I tried to set `CMAKE_CXX_FLAGS=-std=c++{11|14|20}` and `CXX_STANDARD=14`.

Is there anything else I can try?

EDIT: the linked Gentoo issue refers to GCC 11 while the GCC version I used is 10.3.
EDIT 2: Tried also with GCC 11.1, same results.
