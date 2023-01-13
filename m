From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Fri, 13 Jan 2023 22:16:43 +0000
Message-ID: <210324.c1382455343@nixpkgs.nixlore.dev>
In-Reply-To: <210324@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#issuecomment-1382455343
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My advice is to stick with packaging releases. They provide a point of coordination for applications and projects. For example, two relevant projects would be:

 * [ncdu](https://dev.yorhel.nl/ncdu) - uses zig 0.9.1
 * [river](https://github.com/riverwm/river) - uses zig 0.10.0

Applications which require a bleeding-edge compiler will likely prefer to obtain the compiler binary [directly from upstream](https://ziglang.org/download/).
