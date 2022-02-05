From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spruce: Fix build to use go_1_17 and teach go-module a trick.
Date: Sat, 05 Feb 2022 07:07:37 +0000
Message-ID: <158201.c1030566765@nixpkgs.nixlore.dev>
In-Reply-To: <158201@nixpkgs.nixlore.dev>
References: <158201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158201#issuecomment-1030566765
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a 1.17 specific problem (it got a little stricter about the modules.txt folder matching the go.mod folder, and apparently does some undocumented go.mod changes when you run go mod vendor.

It isn't a problem with `buildGoModule`, it is an upstream problem. If it can be fixed there why should we add another workaround? Upstreams will need to fix it eventually anyway won't they?
