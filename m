From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Wed, 04 May 2022 21:26:50 +0000
Message-ID: <169729.c1117953139@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1117953139
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious if this is going to work correctly with newer versions of `spirv-tools` and `spirv-headers`, i found those being restricted by the release description of `intel-graphics-runtime` at https://github.com/intel/intel-graphics-compiler/releases/tag/igc-1.0.11061
