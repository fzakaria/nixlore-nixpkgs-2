From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Fri, 04 Dec 2020 09:50:31 +0000
Message-ID: <105815.c738686386@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-738686386
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers!

It seems to me that specific dependencies cannot be overridden on the nix level, because the nix package simply pulls a clj-kondo uberjar from github releases and feeds that to native-image. I think I'll leave this to the clj-kondo nix package maintainers to figure out. Worst case we can just wait until clj-kondo supports 20.3.0.
