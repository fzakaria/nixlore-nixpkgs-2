From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Thu, 01 Dec 2022 22:13:51 +0000
Message-ID: <163117.c1334515958@nixpkgs.nixlore.dev>
In-Reply-To: <163117@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#issuecomment-1334515958
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found that the sanitizer tests are broken on Darwin. A comment in the file says that too, but they seem to be enabled anyway... https://hydra.nixos.org/build/199311100/nixlog/2

Maybe just explicitly disable darwin support while you're at it
