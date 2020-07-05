From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Sun, 05 Jul 2020 18:21:28 +0000
Message-ID: <92307.c653921748@nixpkgs.nixlore.dev>
In-Reply-To: <92307@nixpkgs.nixlore.dev>
References: <92307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307#issuecomment-653921748
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem is in the pkgconfig file. I mistakenly assumed it was using the CMake config file.

I submitted a PR: https://github.com/open-source-parsers/jsoncpp/pull/1199.

It looks like they support meson now, but I think at least [ethminer](https://github.com/NixOS/nixpkgs/pull/55422) depends on jsoncpp's CMake config files.
