From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Sat, 24 Sep 2022 18:51:27 +0000
Message-ID: <192799.c1257042897@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1257042897
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my setup a load limit twice the cores is too high. It is more likely that my machines run out of memory or starting to swap.

Yea, there's a big difference between a 2-core CI machine, and something like my 128 vCPU server :/
