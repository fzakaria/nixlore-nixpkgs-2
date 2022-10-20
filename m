From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Thu, 20 Oct 2022 21:34:55 +0000
Message-ID: <196940.c1286182168@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286182168
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin requires `libiconv` as an additional dependency for many packages, but we don't have hydra building the tree on darwin to find them. I also don't have a mac so it's hard for me to work on darwin support. Maybe we could propagate `libiconv` in the `R` expression on darwin systems. Any thoughts @collares @bcdarwin?
